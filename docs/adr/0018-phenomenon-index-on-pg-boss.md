# 0018 - The phenomenon index is recomputed by pg-boss jobs, one schedule per phenomenon

- Status: accepted
- Date: 2026-11-30
- Supersedes: `0017-index-recomputation-on-eventbridge-and-lambda.md`
- Amends: `0016-phenomenon-index-computation.md`

## Context

ADR 0017 had EventBridge Scheduler invoke a Lambda function once a minute, to ask Postgres
which indexes were due. None of that AWS side was built, so nothing recomputed an index
except publishing. The hosting will be a process that runs all the time, which ADR 0017
ruled out. The team wanted each recomputation to be an explicit job, with retries and a
history, as Hangfire gives.

**`@nestjs/schedule` with one tick a minute**: no new dependency, but its timers live in
memory, and it has no retries or job history.

**BullMQ**: needs Redis, which the project does not have. Its schedules would live in Redis
and the phenomena in Postgres, and the two cannot be written in one transaction.

**pg-boss with one schedule per phenomenon**: jobs, schedules and events in Postgres, in
the same transaction as the change that makes them. Its schedules take an RFC 5545 rule, so
any interval in whole minutes is exact, which cron cannot do for intervals such as 90
minutes.

**pg-boss managing its own schema**: its default, and the most common setup. But this
project changes its database only through `bun run migrate`, and the application never
changes it on start.

## Decision

**pg-boss runs inside the API.** One instance starts with the application and stops
gracefully before the database pool closes. `JOB_WORKERS=false` makes a process that queues
jobs and writes schedules but works none.

**Its schema is installed by our migrations.** pg-boss starts with `migrate: false`. A
migration runs the output of `getConstructionPlans("pgboss")`, frozen in a file for the
pinned version. An upgrade that changes pg-boss's schema version adds a migration with
`getMigrationPlans`, frozen the same way. Without it, pg-boss refuses to start.

**One computation is one job** in the queue `phenomenon-index`, with the phenomenon's id as
its singleton key. Its `stately` policy keeps at most one job waiting and one running per
phenomenon, so a burst of changes queues one computation. A failed job is retried 3 times,
from 30 seconds and doubling, up to 10 minutes. Then it stays failed, and the next scheduled
run tries again.

**Each published phenomenon has one schedule**, keyed by its id:
`FREQ=MINUTELY;INTERVAL=<refresh interval>`, starting one interval after it is written.
After downtime, one job is sent for the runs that were missed, not one per run.

**Every change writes its jobs and schedules in its own transaction:**

- publishing writes the schedule and queues a computation;
- archiving removes the schedule;
- editing a published phenomenon queues a computation, and writes the schedule again when
  the refresh interval changed;
- saving a partition version publishes the event `partition-version-saved`. The queue
  `phenomenon-index-fan-out` is subscribed to it, and its worker queues a computation of
  every published phenomenon.

This amends ADR 0016: **publishing no longer computes the index in its transaction**, and
being "due" is no longer a query. The computation itself is unchanged: one transaction, the
phenomenon's advisory lock, the delete and `INSERT ... SELECT`, the rules for retired
regions. The lock is now always waited for, so that a computation of a new revision runs
after one of the old revision instead of being skipped.

**On start, a process that works jobs reconciles.** It writes the schedules that are missing
or at another interval, and removes those of phenomena that are no longer published. It
leaves matching schedules alone, so their catch-up after downtime is kept. It also queues
every published phenomenon whose index is missing, or was computed from another revision or
partition version. This is a safety net, and it computes the phenomena published before the
first partition was loaded.

## Consequences

Good:

- No infrastructure besides Postgres, and it works the same locally with `bun run dev`.
- A job, schedule or event exists only if the change that made it commits.
- Each computation has a history in `pgboss.job`: when it ran, how often it was retried,
  and the error it failed with. pg-boss's own dashboard, `@pg-boss/dashboard`, shows the
  queues, jobs and schedules, run against the database as a separate process.
- Any refresh interval is exact, to the minute.

Bad, and accepted deliberately:

- A newly published phenomenon has no index until its first job runs, a few seconds later.
  A failed computation no longer stops publishing: the phenomenon is published, and the job
  is retried.
- pg-boss polls its queues every few seconds and runs its scheduler every 30 seconds, even
  when nothing is due. It needs a process that runs all the time.
- The database cannot pause when idle.
- Upgrading pg-boss can need a migration, which has to be written by hand from
  `getMigrationPlans`.
- `pgboss.schedule` duplicates the refresh interval stored on the phenomenon. The two are
  kept in line by writing both in one transaction, and by the reconciliation on start.
