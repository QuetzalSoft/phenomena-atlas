# 0034 - The previous computation is always part of a notification's baseline

- Status: accepted
- Date: 2026-12-10
- Amends: `0029-index-worsening-notifications.md`

## Context

ADR 0029 compares a new snapshot with the snapshots computed within the window before it, and
allows a window as short as the refresh interval. With both at 5 minutes, "Contaminated water"
missed a rise from 3.49 to 5.25 in one region, with a threshold of 1, and its subscriber got no
mail.

A computation does not finish exactly on its schedule: it saves its snapshot a few hundred
milliseconds to a few seconds after the minute, and by a different amount each time. Two
consecutive snapshots were 5 minutes and 0.18 seconds apart, so with a window of exactly 5
minutes the previous one was just outside it, the region had nothing to compare with, and it was
not notified. Over 24 hours, 114 of that phenomenon's 128 computations had no previous snapshot in
their window. Whether a rise was noticed depended on that drift, not on the index.

A window longer than the refresh interval only hides this: a window that is a multiple of the
interval often loses its oldest snapshot the same way, and when it should hold a single one, the
whole comparison is lost.

Two other ways were weighed:

- **Refuse a window that is not longer than the refresh interval.** It leaves phenomena saved
  under ADR 0029 broken until an admin edits them, and still loses the oldest snapshot of every
  window by chance.
- **Measure the window from the scheduled time instead of when the snapshot was saved.** Snapshots
  do not record it, and a computation queued by publishing or by an edit has none.

## Decision

**The baseline is the comparable snapshots within the window, plus the last comparable snapshot
before the new one when it was computed within the window and one refresh interval before the
new one.** Comparable keeps its meaning from ADR 0029: the same partition version and weighting
key. The refresh interval is the phenomenon's current one.

Everything else in ADR 0029 is unchanged: the best value of that baseline is the previous value
of an alert, a region with no index is left out, and a region with nothing to compare with is not
notified. In particular, after an outage longer than the refresh interval, the computation that
follows is still compared only with what is within its window.

## Consequences

Good:

- A window equal to the refresh interval works as ADR 0029 meant it to: every computation is
  compared with the one before it.
- No setting changes, and no phenomenon has to be edited.

Bad, and accepted deliberately:

- The baseline may reach one refresh interval further back than the window says, by at most one
  snapshot. A rise that started just before the window can be noticed.
- When the refresh interval is lengthened, the extra reach grows with it until the next
  computation; when it is shortened, a computation already queued under the old interval may find
  the previous one out of reach and notify nothing that time.
- "A whole window has passed" since a region was notified is still measured on the times the
  snapshots were saved. With a window equal to the refresh interval, a region that stays bad is
  notified again on the next computation or the one after, depending on the same drift.
