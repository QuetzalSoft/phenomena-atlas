# 0030 - Each phenomenon tells reporters where to make a formal complaint

- Status: proposed
- Date: 2026-12-04
- Amends: `0012-configurable-phenomena.md`, `0023-index-history.md`

## Context

An incident report in the atlas feeds a map. It is anonymous to everyone but its author, nobody
reviews it, and no authority receives it (ADR 0013). People filing one may still believe they have
reported the incident to someone who will act on it. Issue #86 asks that the confirmation before a
report is filed say plainly that it does not replace a formal complaint, and where to make one.

Where to complain depends on the phenomenon: contaminated water goes to the water utility, gender
violence to a prosecutor's office or a help line. So the text and the contacts are defined per
phenomenon, by an admin, like the rest of its definition.

Two questions were left open by the issue:

- **Whether the message is translated.** The interface is in Spanish and English (ADR 0025), but a
  phenomenon's name and description are written once, in the language the admin chooses. Translating
  only the complaint would leave a Spanish name above an English message, and translating every
  admin-written text is a larger change that this one should not decide by itself.
- **Whether editing it counts as a change of the phenomenon for the index history.** Today any change
  to a published phenomenon recomputes its index at once and restarts the history its map can go
  back to (ADR 0018, ADR 0023). Neither is needed when only the complaint changes: it does not affect
  the index, and losing the map's history for a corrected phone number would surprise everyone.

Contacts were weighed as one list of "ways to reach" with a channel each, or as separate lists of
phone numbers and email addresses. Separate lists let the contract check each format, and a website
or another channel can be added later as one more list without breaking clients.

## Decision

**A phenomenon has a formal complaint**: a plain-text message of up to 2000 characters, where line
breaks are kept, and up to 10 contacts. A contact has a label of up to 100 characters, such as
"Línea 103", and up to 5 phone numbers and up to 5 email addresses, with at least one of either.
Phone numbers are digits and spaces with an optional leading `+`; they are dialled as written.

**It is part of the definition**, saved under the same revision and optimistic concurrency as ADR
0012, and public like the rest of a published phenomenon. A new phenomenon starts with an empty
message and no contacts and cannot set them on creation. On update an omitted formal complaint keeps
the current one, so a client that does not know it cannot clear it; an empty message and no contacts
remove it.

**It is written in one language**, like the phenomenon's name and description, and shown as written
whatever the reader's language. Translating admin-written content is left for a future decision that
covers all of it.

**Changing only the formal complaint does not change the map.** The revision still grows and
`updatedAt` still moves, so clients keep detecting conflicts and seeing when it was edited. But the API
also keeps the revision and the time of the phenomenon's last change of anything else, and those,
not `revision` and `updatedAt`, are what the index is computed from and where its history starts.
So such a change does not recompute the index, and an index or snapshot may report a
`phenomenonRevision` older than the phenomenon's `revision`.

**The web shows it in the dialog that confirms a report**, after the report's summary: the message,
then the contacts, with phone numbers as `tel:` links and emails as `mailto:` links. With no message
and no contacts the dialog is unchanged.

## Consequences

- People are told, before filing, that the atlas is not a complaint channel, in the words that fit
  each phenomenon.
- An admin can correct a number at any time without cutting the map's history or forcing a
  recomputation.
- A reader of the English interface may see a message in Spanish. That is already true of names and
  descriptions.
- The history no longer starts at `updatedAt` in every case, which a client that assumed it did has
  to stop assuming; the contract says so.
- Phone numbers are checked for shape only. Nothing checks that they work; keeping them current is
  the admin's job.
- A website, a WhatsApp number or an address cannot be given yet. Each would be one more list in a
  contact.
