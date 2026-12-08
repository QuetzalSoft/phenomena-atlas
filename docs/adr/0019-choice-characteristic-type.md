# 0019 - The category characteristic type is renamed to choice

- Status: accepted
- Date: 2026-11-26
- Amends: `0012-configurable-phenomena.md`, `0013-incident-reports.md`

## Context

Phenomena are about to be grouped into categories, so that a map can show every
phenomenon of one category as a layer of the same view (ADR 0020). "Category" is the
natural name for that grouping, and the one the team already uses for it.

The contract already uses the word for something else: a characteristic of `type:
"category"`, with "category options", whose value is one option of a closed list (ADR
0012). Keeping both meanings would put two unrelated things under one name in the
contract, the database, both clients and conversation, which is what `domain.md` exists to
prevent. One of them has to be renamed, and the characteristic type is the one with the
less precise name: what it holds is a choice among options, not a category.

`AGENTS.md` and `docs/release.md` require expand/contract for a rename, because pinned
mobile clients outlive a release. That rule protects clients of a released contract. This
one has none:

- the only stable release is 0.0.0, which has no phenomena; the `category` type exists only
  on `develop`, in 0.1.0 prereleases;
- no mobile client exists yet;
- the API and the web, the only consumers, are migrated in the same sprint, before the next
  release.

Expand/contract here would ship both names in the first release that has phenomena, and
keep the old one until a contract phase that nothing needs.

## Decision

**The characteristic type is renamed from `category` to `choice`, in one step.**

| Before | After |
|---|---|
| `type: "category"` | `type: "choice"` |
| `CategoryCharacteristic` | `ChoiceCharacteristic` |
| `CategoryOption` | `ChoiceOption` |
| `duplicate_category_option_key` | `duplicate_choice_option_key` |
| `category_without_options` | `choice_without_options` |
| `category_option_removed` | `choice_option_removed` |
| `unknown_category_option` | `unknown_choice_option` |
| `category_option_retired` | `choice_option_retired` |

Nothing else about the type changes: its options, weights, retiring rules and value in the
weighting function are those of ADR 0012.

**It ships as its own contract pull request**, before any of the categories work, so that
the API and the web can adopt the rename on its own and the categories change is reviewed
without it.

**That pull request is merged by bypassing the `contract` check on `develop`.** Against
`develop` the rename is breaking, and the check is right to say so. Against `main`, which is
what clients are pinned to, `oasdiff` reports no breaking change, because `main` has no
phenomena. The bypass is recorded here so that it is not a precedent: it is justified only
because the renamed shape was never released.

**The API migrates saved definitions.** Every characteristic stored with `type: "category"`
is rewritten to `"choice"`. Incident reports are not touched: they store the key of the
chosen option, which does not change.

**"Category" from now on names only the grouping of phenomena.**

## Consequences

Good:

- One word, one meaning, as `domain.md` requires.
- No release ever carries both names.
- Reports, and therefore every index already computed, are unaffected.

Bad, and accepted deliberately:

- `develop` breaks for any client pinned to a 0.1.0 prerelease from before this change,
  until it moves to the new one. The API and the web must adopt the rename in the same
  sprint, and nothing on `develop` can be released before they do.
- The `contract` check is bypassed once. A bypass is the escape hatch `AGENTS.md`
  describes, and using it weakens the rule that it is not a normal route.
- ADR 0012 and ADR 0013 still say "category" for the characteristic type. They are
  immutable; read "choice" wherever they do.
