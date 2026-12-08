# 0025 - The interface and the mail follow a language each account chooses

- Status: accepted
- Date: 2026-12-02
- Amends: `0014-account-details-are-edited-through-the-api.md`

## Context

The web interface is written in one language. The product serves the Guadalajara
metropolitan area, so it has to be available in Spanish and in English, and the mail it
sends (`0027-email-over-smtp.md`, issue #45) has to reach each person in the language they
prefer.

Only the interface and the mail are in scope. Content that admins write, such as phenomenon
names and descriptions, characteristic and option labels and region names, stays in the
language it was written in. Translating it would change the contract, the database and the
editors (ADR 0011, ADR 0012), and is a separate decision.

Three facts shape the choice:

- The API sends the mail, in a job queued when something happens (ADR 0018), and must know
  the recipient's language without calling Keycloak.
- Keycloak shows its own login and registration pages and sends its own mail (ADR 0008,
  `0027-email-over-smtp.md`), so those must follow the same language or the person sees two.
- The API already returns a stable `code` with every error, so a client can translate an
  error without reading its English `message`. Role and status values are identifiers and
  do not change.

Where to keep the preference was the open question: in the API database, as a Keycloak user
attribute, or only in a browser cookie. A cookie cannot reach the API's mail jobs, and a
Keycloak attribute would make every mail job depend on Keycloak being up.

## Decision

**Languages.** Spanish (`es`) and English (`en`). Spanish is the default.

**Every account has a language**, stored in the API database as `account.locale`, with the
value `es` or `en`. It is what the API uses to choose the language of the mail it sends.

**Only its owner changes it.** A new operation, `updateMyLocale` (`PUT /accounts/me/locale`,
minimum role `user`), sets the language of the calling account. No operation changes the
language of another account, admins included. The `Account` model carries `locale`.

**A new account starts with the language the person was using.** The web sends that
language to Keycloak as `ui_locales` when it starts a sign-in or a sign-up: the one in the
cookie, or else the one the browser prefers, or else Spanish. The account is created from the
`locale` claim of the first token when it is `es` or `en`, and with `es` otherwise.

**Keycloak gets a copy.** `updateMyLocale` writes Keycloak's `locale` attribute first and
the local row after, the same order and the same failure codes as ADR 0014 (503
`account_update_unavailable` when Keycloak is down). Keycloak uses the attribute for its
own pages and mail. The API database stays the source for the mail the API sends.

**The web keeps a cookie, and the account wins.** The language dropdown in the header
works for everyone:

- An anonymous visitor's choice is stored in the `NEXT_LOCALE` cookie, and the rest of the
  site follows it. The URLs do not change: there is no language in the path.
- For a signed-in person, choosing a language also calls `updateMyLocale`. When the account
  has a language that differs from the cookie, the account's language is applied and the
  cookie is updated.
- The page's `lang` attribute is set to the current language.

**Only registered accounts receive mail.** Mail is addressed to accounts, so its language is
always `account.locale`. A recipient without an account is out of scope; if one is ever
added, its language is a new decision.

**Messages live in the web repository**, one catalog per language, handled by `next-intl`
without language prefixes in the URL. Every user-visible string goes through the catalog,
and CI fails when a key exists in one language and not in the other. Mail templates are
kept per language in the API repository and chosen by `account.locale`.

**Errors are translated by their `code`.** The web maps each contract error code to a
message and falls back to a generic one for an unknown code. It never shows the API's
`message`.

## Consequences

Good:
- Mail and interface follow one preference, and the mail path does not depend on Keycloak
  being up.
- Keycloak's pages and mail match the language of the account.
- URLs, routes and sign-in redirects stay as they are.
- Adding a language means adding a catalog, a mail template set and a realm translation.

Bad, and accepted deliberately:
- A shared link opens in the language of whoever receives it, not of whoever sent it, and
  search engines do not index one version per language.
- The language exists in two places, the API database and Keycloak's attribute, and a failed
  write between them is possible. The order from ADR 0014 keeps Keycloak from being behind,
  and the local row is the one the API trusts.
- Phenomena and regions appear in one language even when the interface is in the other.
- Every pull request that adds text must add it in both catalogs, and every mail template in
  both languages.
- The end-to-end tests find elements by text, so they need the language fixed, or to find
  elements by role and test id.
- Keycloak's translations live in the realm file and are a second place to update.
- The first token of a sign-up carries the language only because the realm maps Keycloak's
  `locale` attribute to a `locale` claim. The realm file in the API repository and its copy
  in the web repository's end-to-end tests both do; a realm without the mapping creates
  every account in Spanish.
