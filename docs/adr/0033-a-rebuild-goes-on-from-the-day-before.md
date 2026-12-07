# 0033 - An index history rebuild goes on from the day before its date

- Status: accepted
- Date: 2026-12-07
- Amends: `0032-index-history-rebuild-after-a-bulk-load.md`

## Context

ADR 0032 rebuilds a phenomenon's index history from the first date of a load. Its first step
starts from no previous index and takes every report counted by then as the reports of that
one step. Two things went wrong with it in use (#94):

- **A spike where the rebuild starts.** When the phenomenon already had reports before that
  date, the first step counts all of them at once. A `count` in the weighting function makes
  `(1 - 1/count)` close to 1, and old reports weigh as much as new ones. Loading six files of
  one history in date order, each rebuild finishing before the next load, gave six such
  spikes: on one of those days 291 regions were red instead of 59, and the history took about
  three days to settle each time.
- **The day before disappears.** The rebuild replaced the history from the start of its first
  day. The snapshot that closes the day before is at that instant, but the first replayed
  step is the end of the first day, so the day before was left with no snapshot.

ADR 0032 expected several files in a row to cost one rebuild. That only holds when they arrive
before the rebuild runs; a rebuild takes seconds, so an analyst loading files one by one gets
one rebuild per file.

## Decision

**A smoothed rebuild goes on from the last snapshot before its date**, the one at or before the
start of the first day, when it was made under the current revision, partition version and
weighting key. No report of the load counts before the end of the first day (ADR 0032), so that
snapshot still holds: the replay blends its first step into it, as the live computation blends
into the previous one. When there is no such snapshot, the replay starts from nothing, as in
ADR 0032.

**A rebuild whose date is the limit one year back starts from nothing.** The request clips an
older date to that limit, so the load may hold reports older than any snapshot before it. Those
still count in the first step, as ADR 0032 says, which a snapshot made before they were loaded
never counted.

**A rebuild replaces the history from its first step**, not from the start of its first day.
The snapshot that closes the day before stays.

A phenomenon that is not smoothed computes every step from every report counted by then, so it
has no previous index to go on from and is unchanged.

## Consequences

Good:

- Loading a history file by file gives the same history as loading it at once.
- A load about a recent stretch of a long history leaves the earlier part as it was and joins
  it without a jump.
- No day of the history is lost where a rebuild starts.

Bad, and accepted deliberately:

- A rebuild trusts the snapshot it goes on from. A report removed since that snapshot was made
  stays in it, as it already stays in the steps computed live (ADR 0032).
- A load that reaches the limit one year back still starts from nothing, with its spike in the
  first step.
- Between that snapshot and the first step, any snapshot made live during the first day stays
  as it was, while the replay goes on from the snapshot before it. Both counted the same
  reports, so they differ only by the approximation ADR 0032 already accepts.
