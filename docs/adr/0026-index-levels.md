# 0026 - Each index color stop names a level and carries a recommendation

- Status: accepted
- Date: 2026-12-03
- Amends: `0022-index-color-stops.md`

## Context

Selecting a region on the map should say where it stands and what to do about it, such as
"Nivel actual: alto · Si necesitas ayuda, llama al 911" for gender violence, or "No consumas
el agua de esta zona. Repórtala a SIAPATEL 073" for water quality. The SRS asks for a
recommendation per phenomenon and level, set by an admin, with the contacts to report to or
ask for help (FR10, FR5).

The index has no levels of its own. An admin sets 2 to 7 color stops per phenomenon
(ADR 0022), and the map interpolates colours between them. Questions to settle:

- what a level is;
- where the recommendation and its contacts live;
- how a client tells whether a region's risk went up or down.

**Three fixed levels** (low, medium, high), with their own thresholds, would match the SRS
word for word, but a second set of thresholds beside the stops can disagree with the colours:
a region painted orange could read as "medium". The stops already say where each colour
starts.

## Decision

**A level is a color stop.** A phenomenon has `indexLevels`: one per color stop, in the same
order, each with a `name` (1 to 40 characters, such as "bajo") and a `recommendation` (up to
500 characters, may be empty). A region is at the level of the last stop its index reached in
the direction the stops run, and at the first level when it has not reached the second stop.
A region with no index is at no level.

**The recommendation is plain text, with up to 5 contacts beside it.** A contact has a label
(such as "Emergencias"), a channel (`phone` or `whatsapp`) and a number, and the map shows it
as a link that starts a call or opens a WhatsApp chat. A WhatsApp number carries its country
code, such as `+52 33 5164 4440`, because a WhatsApp link needs it; a phone number may be a
short line such as `911` or `073`.

**Levels are optional and kept apart from the stops.** `IndexColorStops` stays an array of
numbers, so this change is additive and no client breaks. A phenomenon without levels is
painted as before, and its map shows no level or recommendation. Levels must be as many as the
stops (`index_levels_mismatch`). On update an omitted `indexLevels` keeps its value and `null`
clears it, as with the other optional fields (ADR 0015). Changing the number of stops
therefore requires sending levels of the new length or `null` in the same change.

**Levels are part of the definition**, saved under the same revision. Like the stops, they
leave the weighting key of ADR 0021 alone: no index value moves when they change.

**The client works out the level and the trend.** The level comes from the region's value and
the stops. Whether the risk went up, down or stayed is the comparison with the previous
computation in the index history (ADR 0023): with increasing stops a higher value is more risk,
with decreasing stops a lower value is.

## Consequences

Good:

- The level a region shows always matches its colour.
- The admin writes recommendations next to the stops they belong to.
- No breaking change to the contract.

Bad, and accepted deliberately:

- Up to 7 levels, not the 3 the SRS names. An admin who wants three sets three stops.
- An admin repeats a contact in every level that needs it, such as 911 in medium and high.
- The trend compares with the previous computation, which is the previous day only when the
  refresh interval is a day.
