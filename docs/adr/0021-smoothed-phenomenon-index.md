# 0021 - A phenomenon's index can be smoothed with its previous value

- Status: accepted, amended by `0024-index-smoothing-half-life.md` and
  `0032-index-history-rebuild-after-a-bulk-load.md`
- Date: 2026-12-01
- Amends: `0012-configurable-phenomena.md`, `0015-phenomenon-refresh-interval.md`,
  `0016-phenomenon-index-computation.md`

## Context

Every computation evaluates the weighting function over all of a phenomenon's reports
(ADR 0016), so a report filed two years ago weighs as much as one filed yesterday. Admins
want to decide, per phenomenon, how much the previous index weighs in the next one.

**Blending the previous index with a computation over every report**: amortises jumps, but
counts the old reports again on every run, so the result depends on how many runs there
were.

**A half-life on the previous index, or on each report's age**: independent of how often
the index is computed, but not what was asked for: a weight of the previous computation.

**A window of the last N days**: simple, but a report stops counting all at once.

**A `previous` node in the weighting function**: the most flexible, but it has the problems
of the first option, and is harder for an admin to use.

## Decision

**A phenomenon may be smoothed by a weight of 1 to 99 percent**, `p`. It is part of the
definition, saved under the same revision, and handled like the refresh interval (ADR 0015):
a new phenomenon starts without smoothing, and on an update, an omitted weight keeps the
current one. Null turns smoothing off.

**A smoothed computation is exponential smoothing over the new reports.** It evaluates the
weighting function over only the reports filed since the previous computation, and gives
each region `(1 - p/100) * new + p/100 * previous`. Where the previous value is undefined the
region takes the new one, and where the new one is undefined, such as a mean over no new
reports, it keeps the previous one. A `count` with no new reports is 0, so the index decays
towards 0 while nothing is reported.

**The index is computed from every report, with nothing kept, when**:

- the phenomenon is not smoothed, which is exactly the computation of ADR 0016;
- it was never computed, or its last computation did not record what it used;
- the partition version changed, because regions changed and reports are reassigned;
- the weighting key changed: a hash of the weighting function and of what it reads of the
  characteristics, which is the type of each characteristic it aggregates and the key and
  weight of each option of a choice it aggregates. A change of name, description, labels, refresh interval or
  of the weight itself does not change the key.

**A run caused only by a change that leaves the weighting key and partition version alone
records the new revision and changes no value.** Renaming a smoothed phenomenon must not
move its map. So a smoothed index takes one step per scheduled run, not one per change.

**Each computation records the last report it read and its weighting key**, in
`phenomenon_index_computation`. The next smoothed computation reads the reports with a
greater id. Filing a report takes the phenomenon's advisory lock in shared mode, and a
computation takes it exclusively, so when a computation reads the last id, no report of that
phenomenon is being inserted, and any later one gets a greater id.

## Consequences

Good:

- Old reports fade, at a pace an admin sets per phenomenon, with no release.
- No report is counted twice.
- A phenomenon that is not smoothed computes exactly as before.

Bad, and accepted deliberately:

- How fast old reports fade depends on both the weight and the refresh interval: changing
  the interval changes the pace.
- A smoothed index depends on the history of computations, so it cannot be recomputed from
  the reports alone. Removing a report does not remove what it already contributed, until
  the next full computation.
- Reweighing a choice option, changing the function or changing the partition discards
  the smoothing and starts again from every report.
- A scheduled run that falls behind a change of revision only records that revision, so the
  index skips one step.
- Filing a report waits while the phenomenon's index is being computed.
