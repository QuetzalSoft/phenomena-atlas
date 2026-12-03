# 0022 - A phenomenon's map is painted through color stops an admin sets

- Status: accepted, amended by `0026-index-levels.md`
- Date: 2026-12-01
- Amends: `0012-configurable-phenomena.md`

## Context

The home page paints every region by its phenomenon index, greenest where the index is
lowest and reddest where it is highest. The weighting function is an arbitrary expression
of constants, population and report aggregates (ADR 0012), so an index can be any real
number: negative, a fraction, or millions. Its scale differs between phenomena and changes
whenever an admin edits the function. Something has to decide which value is the greenest
and which the reddest.

**Relative to the latest computation** (min-max, quantile classes, or min-max clipped at
percentiles): needs nothing from the admin and works for any range. But some region is
always red, even when every region is fine, because it measures "worse than the others",
not "bad". And colours cannot be compared from one computation to the next.

**A squashing function** (a sigmoid of a z-score, or a signed logarithm): maps every real
into a bounded range, but the statistics still come from the latest computation, so it
shares the problems above, and a legend for it is hard to read.

**Relative to the history of computations**: comparable over time with nothing asked of the
admin, but it needs a history the API does not keep (ADR 0016 keeps only the last
computation), and it must start again whenever the function changes.

**Absolute, set by the admin**: the admin knows what the function computes and what value
is worrying. Colours mean the same thing every day. It is one more thing to define.

## Decision

**Each phenomenon has index color stops: 2 to 7 index values an admin sets.** The first is
painted the greenest and the last the reddest. They are finite and strictly increasing, or
strictly decreasing when a higher index is better, such as the share of drinkable water
samples.

**The colours come from one fixed ramp, not from the admin.** Stop `i` of `n` takes the
colour at `i / (n - 1)` along a green, yellow, red ramp whose lightness also changes, so
that it reads for colour-blind people and in grey. Between stops the colour is interpolated
linearly; beyond the first or last stop it is that stop's colour. Stops in between let the
admin say where yellow is without choosing colours, and every map of the atlas reads the
same way.

**A region with no index is painted apart**, grey with a hatch, never green: no index is
not the same as a low one.

**Stops are part of the definition**, saved under the same revision and handled like the
category (ADR 0020): a new phenomenon starts without them, an omitted value on update keeps
the current one, and a published or archived phenomenon always has them, so publishing
without them is refused. Like a rename, a change of stops leaves the weighting key of
ADR 0021 alone: a smoothed index only records the new revision, and no value moves. The
colours are applied by the client, so the map repaints as soon as it reads the new stops.

**The index is read through `GET /phenomena/{id}/index`**, public like the phenomenon,
which returns the last complete computation. A client matches regions by id, because
right after the partition changes the computation may still be on the previous version.

## Consequences

Good:

- A region is red because its value is worrying, not because it is the worst of the map.
- Colours are comparable over time and across the regions of one map.
- Every map uses the same palette and the same "no index" style.
- Changing the stops repaints the map at once and never moves an index value.

Bad, and accepted deliberately:

- An admin must know the scale of their own function to choose good stops, and must review
  them when the function changes: stops left behind may paint a whole map one colour.
- Colours of two phenomena are only as comparable as the admins made their stops.
- Admins cannot choose colours, so a phenomenon that needs a different palette needs a new
  decision.
