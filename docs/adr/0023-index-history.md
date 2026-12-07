# 0023 - The phenomenon index keeps a history the map can go back through

- Status: accepted, amended by `0029-index-worsening-notifications.md`,
  `0030-formal-complaint.md` and `0032-index-history-rebuild-after-a-bulk-load.md`
- Date: 2026-12-02
- Amends: `0016-phenomenon-index-computation.md`

## Context

The home map paints the last computation of a phenomenon's index (ADR 0016, ADR 0022). People
want to move back in time under the map and see the index as it was computed before. ADR 0016
keeps only the last computation, so there is nothing to go back to.

**Computing the past on read**: the index as of a date could be recomputed from the reports
filed until then. It needs no storage, but a smoothed index (ADR 0021) depends on the history
of its computations and cannot be rebuilt from the reports, and every step of a slider would
run the weighting function over every region.

**One row per region and computation**: the natural shape, but 1470 regions computed every 5
minutes is over 150 million rows a year for one phenomenon.

**One row per computation, with the values as arrays**: about 24 KB per computation at 1470
regions, read and written as one row.

Which computations to show is also a choice. A computation made on an earlier partition
version has other regions, and one made under an earlier definition may measure something
else or be painted by other stops.

## Decision

**Every computation that changes the index is saved as a snapshot**, in the same transaction:
`phenomenon_index_snapshot` holds, per computation, when it started, the revision and partition
version it used, and the region ids and values as two aligned arrays. A run that only records a
new revision (ADR 0021) changes no value and saves none.

**Snapshots are kept for 7 days, then thinned to the last of each day.** A daily job deletes
the older ones that are not the last of their day in the metropolitan area
(`America/Mexico_City`). Storage stays bounded at a phenomenon's refresh interval without
losing the long trend.

**A map goes back only as far as its current regions and definition.** The history shown
starts at the later of the current partition version's creation and the phenomenon's last
change. Everything in it is painted on the current regions with the current color stops, so
two instants compare by colour. Older snapshots are still kept by the rule above, but not
shown.

**Read through `GET /phenomena/{id}/index/history` and `.../history/{snapshotId}`**, public
like the phenomenon. A snapshot is returned in the shape of the index itself.

## Consequences

Good:

- The map can be replayed over time, smoothed phenomena included.
- One row per computation keeps writes and reads cheap.
- Every instant shown is comparable with the others and with now.

Bad, and accepted deliberately:

- The history starts when this is deployed: nothing before it can be shown.
- Any change to a phenomenon, even a rename or new stops, hides its history so far.
- Changing the partition hides the history of every phenomenon.
- Past 7 days, a day shows only its last computation.
