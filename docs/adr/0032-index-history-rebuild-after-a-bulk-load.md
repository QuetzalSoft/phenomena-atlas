# 0032 - Loading reports from the past rebuilds the index history from their date

- Status: accepted, amended by `0033-a-rebuild-goes-on-from-the-day-before.md`
- Date: 2026-12-04
- Amends: `0021-smoothed-phenomenon-index.md`, `0023-index-history.md`

## Context

ADR 0031 lets analysts load incident reports in bulk, and says a loaded report counts like
any other: from the next computation. For reports about the past that is wrong in two ways.
The map shows them as if they had just happened, and a smoothed index (ADR 0021, ADR 0024)
takes all of them as the new reports of one step, so a year of history makes one jump. The
timeline (ADR 0023) cannot show the past the file describes, which is the reason to load it.

Inserting into the past is hard because a smoothed index depends on the chain of its earlier
computations. Changing one step changes every later one, and a computation cannot be redone
from the reports alone (ADR 0021). The history keeps every computation for 7 days and one a
day after that (ADR 0023), and only shows what shares the current definition and partition.

How to give the loaded past a history was weighed:

- **Do nothing.** Honest, and what ADR 0031 does until now, but the load is little use for
  the timeline.
- **Replay every computation the phenomenon would have made, at its refresh interval.**
  The truest, but a year at 5 minutes is over 100,000 steps and about 2.5 GB of snapshots, and
  ADR 0023 deletes everything past 7 days except one a day as soon as the daily job runs.
- **Replay one step a day.** Cheap, and enough for the days the history keeps one for, but
  it makes the last 7 days coarser than the live ones.
- **Replay a step a day for the old days and at the refresh interval for the last 7.**
  The shape the history has anyway.

Facts that shape the choice:

- A half-life makes the pace of forgetting depend on time alone (ADR 0024). Steps of
  different lengths therefore give nearly the same index as many short ones, which is what
  makes coarser steps acceptable. It is an approximation, not an equality.
- A report about the past has no filing time that places it. Its `occurredOn` is a day
  (ADR 0013), and the load keeps the time it was loaded (ADR 0031).
- A computation holds the phenomenon's lock exclusively and a rebuild is long. Holding it
  throughout would stop reports from being filed.
- Notifications compare a computation with the earlier ones in the same window (ADR 0029).
  A replay must not tell anyone anything, and must not make the next computation look like a
  rise.

## Decision

**A load that adds reports older than the last computation asks for a rebuild.** In the
transaction of the load, the API records, for that phenomenon, the earliest `occurredOn` of
the file as the date to rebuild from, keeping the earlier one if a request is already
waiting. Loading several files in a row therefore asks for one rebuild, from the earliest
date. A load that adds nothing older than the last computation asks for none.

**A rebuild is a background job, one at a time per phenomenon**, on the queue the index
already uses (ADR 0018), with the same retries. A computation of the same phenomenon that is
due while it runs waits for it.

**A rebuild replays the index from the date it was asked for to now**, over the current
definition and the current partition, and replaces what the history held from that date.
It goes back at most one year from now. Reports older than that still count, all of them in
the first step, which is the one at that limit.

- **Which reports count when.** A loaded report counts from the end of its `occurredOn` in the
  metropolitan area (`America/Mexico_City`), or from the time of its load if that is earlier,
  so it never counts in the future. Any other report counts from the time it was filed, as it
  did live. Reports are placed in the current regions as in ADR 0016.
- **Which steps.** A step at the end of each day before the last 7 days, and steps at the
  phenomenon's refresh interval within them. A step is computed as ADR 0021 and ADR 0024 say,
  with the time since the previous step, so a phenomenon without smoothing is computed from
  every report counted by then.
- **Where it starts.** From no previous index: the first step takes every report counted by
  then as its new reports, as a computation after a change of the definition does
  (ADR 0021), and the steps after it smooth over the one before.
- **What it saves.** One snapshot per step, marked as rebuilt, stamped with the current
  revision and partition version. Rebuilt snapshots are thinned like any other (ADR 0023).

**The rebuild takes the lock only twice.** At the start, to fix the last report it will read
and the instant it stops at. It then replays without the lock, and with no effect on filing.
At the end, it takes the lock exclusively, replaces the snapshots from the date it rebuilt
from, runs one more step from where it stopped to now over the reports filed since, and
writes the current index and its computation record in the same transaction. Computations
that ran meanwhile are replaced by that one step.

**A rebuild sends no notification.** None of its steps is compared with an earlier one, and
neither is the index it writes over the one it replaces. The next scheduled computation
compares with the rebuilt snapshots, as with any others (ADR 0029).

**The history shows what a rebuild covers.** The part of the history shown starts at the
earliest snapshot from which every later one was made, or rebuilt, under the current revision
and partition version, instead of at the later of the partition's creation and the
phenomenon's last change (ADR 0023). Without a rebuild this is the same instant as before.
A rebuild from a date earlier than the last change shows history that the change would have
hidden.

**Analysts can see where a rebuild is.** A new operation of the contract, for analysts,
answers whether the phenomenon's history is up to date, waiting for a rebuild or being
rebuilt, and from which date.

## Consequences

Good:

- A file of past reports gives a timeline that matches the dates in it.
- A smoothed index does not jump when a year of reports arrives.
- Filing is never blocked for the length of a rebuild.
- Several files in a row cost one rebuild.

Bad, and accepted deliberately:

- A rebuilt history is not what the phenomenon would have computed. Steps are a day long
  before the last 7 days and the order of reports inside a day is lost, so it approximates the
  live index, and the approximation is not marked on the timeline.
- Between the rebuild and what was computed live, the timeline has a seam where the replayed
  step meets the live ones.
- A rebuild replaces live snapshots from its date onward. The computations that ran in the
  meantime, and the ones it replaced, are lost.
- A rebuild goes back one year at most, so the part of a file older than that has no history
  of its own: it counts all at once, in the first step. The year is a first estimate of what
  a rebuild can do in reasonable time, and can change with a new record once it is measured.
- The cost grows with the days between the date and now, and with the reports, up to a year
  of daily steps and the 7 days of steps at the refresh interval.
- A loaded report counts from the end of its day, not from the moment it happened. A report
  about today counts from its load.
- Removing a report later does not rebuild the history: it stays in the steps already
  computed, until the next rebuild or the next computation from every report (ADR 0021).
- Reports loaded before rebuilds exist are not rebuilt, unless a later load asks for one from
  an earlier date.
