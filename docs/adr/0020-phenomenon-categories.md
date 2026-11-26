# 0020 - Every phenomenon belongs to one category from a closed list

- Status: accepted
- Date: 2026-11-26
- Amends: `0012-configurable-phenomena.md`, `0015-phenomenon-refresh-interval.md`

## Context

Each phenomenon has its own map (ADR 0012). The maps are going to let a person pick a
category, such as violence, and show every phenomenon in it as a separate layer of the
same view. That view is future work; what it needs first is that every phenomenon says
which category it belongs to.

Questions to settle:

- whether a category is a text typed on each phenomenon or an entity of its own;
- how many categories a phenomenon has, and when it must have one;
- how names are kept from repeating;
- who keeps the list, and who can read it.

**A text on each phenomenon** needs no new endpoints, but a typo ("Violencia" against
"Violensia") silently creates a second category, the layered view would then split one
group in two, and renaming a category means editing every phenomenon in it.

"Category" already named a characteristic type. ADR 0019 renamed that type to choice, so
the word is free for this.

## Decision

**Categories are a closed list, and a phenomenon refers to its category by id.** A
category has an id, a name and a description. Renaming a category renames it for every
phenomenon in it, because none of them stores the name.

**A phenomenon has exactly one category.** Not several: a layered view of a category must
be able to say which phenomena are in it without one appearing in two views for reasons
nobody chose.

**A draft may have no category; nothing else may.** Publishing a phenomenon without one is
refused, and so is saving a published or archived phenomenon without one, with the code
`phenomenon_without_category`. It is the same rule as an incomplete weighting function:
a draft can be saved half-built, a published phenomenon cannot.

**Names are unique ignoring case, accents and repeated spaces.** "Violencia" and
" violéncia " are the same name. The API saves a name with its leading and trailing spaces
removed and every run of spaces inside it reduced to one, and compares names after
lowercasing them and removing accents. A name already taken is refused with
`category_name_taken`, and `details.categoryId` says which category has it.

**Admins keep the list.** Only admins create, rename, describe and delete categories. A
category can only be deleted while no phenomenon uses it, whatever that phenomenon's
status, with `category_in_use` otherwise; the database enforces it with a foreign key.

**Categories are created where they are needed, too.** The category picker of the
phenomenon editor searches the existing categories and offers to create one when no name
matches. When the name turns out to be taken, the client selects the category that has it,
using `details.categoryId`. Creating a category there is the same operation as on the admin
page, so the same rules apply.

**Everyone can list categories**, anonymous visitors included, because the future map
view offers them to anyone. The list carries names and descriptions only, and no count of
phenomena, so that it does not reveal that a category has drafts.

**On an update, an omitted `categoryId` keeps the current category, and `null` clears
it.** ADR 0012 saves a definition as a whole, but ADR 0015 made an omitted field keep its
value so that a client built before the field cannot reset it. The same applies here, and
a client that does want to clear the category of a draft says so with `null`.

**Phenomena saved before this change have no category.** The migration adds a nullable
`category_id`. Published and archived phenomena keep their status, but cannot be saved
again until an admin gives them one.

## Consequences

Good:

- A typo cannot create a category, and a rename is one change.
- The future layered view groups phenomena by id, with nothing to normalize.
- Creating a phenomenon is unchanged for a client that does not know categories.

Bad, and accepted deliberately:

- A phenomenon cannot be in two categories. If a view ever needs that, the cardinality
  changes, and that is a breaking change of the contract.
- Published phenomena from before this change exist without a category, against the rule,
  until an admin assigns one. Saving them is refused until then.
- On an update, a `categoryId` has three states: omitted, `null` and an id. It is one more
  departure from "a definition is saved as a whole".
- An unused category has to be deleted by hand; nothing cleans the list up.
- Uniqueness ignores accents, so two names that differ only by an accent, which a language
  could treat as different words, cannot coexist.
