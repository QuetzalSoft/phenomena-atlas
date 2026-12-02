# 0024 - A smoothed index forgets by half-life and drifts to a rest value

- Status: accepted
- Date: 2026-12-02
- Amends: `0021-smoothed-phenomenon-index.md`

## Context

ADR 0021 smooths an index with a weight `p` of the previous computation. Two of its
consequences turned out to matter in use:

- Where the new value is undefined, the region keeps the previous one. A `mean`, `min` or
  `max` over no new reports is undefined, and so is any function that contains one, since an
  undefined operand makes the whole expression undefined. So the map of such a phenomenon
  never cools down while nothing is reported: a region painted red stays red.
- How fast old reports fade depends on both the weight and the refresh interval, so
  changing the interval changes the pace, and a worker that was down for hours applies a
  single step.

**Treating an undefined new value as 0**: works for counts, but 0 is a value of the
function, such as the lowest severity, so it would paint "nothing reported" as "low".

**Fading regions to no index after a while**: avoids inventing a value, but the map would
turn grey where it used to be green, which reads as "unknown" rather than "calm".

**Weighting each report by its age over every report**: independent of the history of
computations, but a weighted mean does not move at all when nothing is reported, which is
the very problem.

## Decision

**Smoothing is a half-life `H`, in minutes, and a rest value `r`**, replacing the weight. It
is part of the definition, under the same revision, handled like the weight was: a new
phenomenon starts without smoothing, an omitted value on an update keeps the current one, and
null turns smoothing off.

**A smoothed computation keeps `k = 0.5 ^ (t / H)` of the previous index**, where `t` is the
time since the previous computation that wrote values. Each region gets
`(1 - k) * new + k * previous`, with `new` evaluated over the reports filed since then, as in
ADR 0021. Where `new` is undefined it is taken as `r`, so the region drifts towards `r` while
nothing is reported, halfway every `H`. Where the previous value is undefined the region takes
the new one, and a region with neither stays without index: one that never had a report is not
painted as calm.

A computation that only records a new revision (ADR 0021) writes no values and does not move
the time `t` is measured from.

Everything else in ADR 0021 holds: when the index is computed from every report, the
weighting key, and recording the last report read.

**Existing weights are converted** to the half-life that keeps the same pace at the current
refresh interval, `H = interval * ln 2 / ln(100 / p)` rounded to a minute, with a rest value of
0.

## Consequences

Good:

- Every weighting function cools down while nothing is reported, means included.
- The pace depends on time alone: changing the refresh interval, or running late, does not
  change it.
- The admin sets the pace in a unit people read, such as "half every 2 days".

Bad, and accepted deliberately:

- The rest value is a value the function did not compute. An admin has to choose it to mean
  "calm" for that phenomenon.
- A phenomenon converted from a weight changes behaviour: a mean that used to stay put now
  drifts to 0.
- A breaking change of the contract: `previousIndexWeightPercent` is gone. Only develop had
  it, and main has no phenomena.
