# 0028 - A person's new email is confirmed by Keycloak before it replaces the old one

- Status: accepted
- Date: 2026-12-03
- Amends: `0014-account-details-are-edited-through-the-api.md`,
  `0027-email-over-smtp.md`

## Context

ADR 0014 lets a person and an admin edit an account's first name, last name and email
through the API, which writes them to Keycloak. It left open whether a changed email has to
be verified again (#51). ADR 0027 turned `verifyEmail` on and had the API mark a changed
email unverified.

That made the new address replace the old one at once, with nothing sent. The person's open
session kept working, and only the next time they signed in did Keycloak block them and send
a link to the new address. Someone who changed their own email learned that it needed
confirming only after signing out, and a mistyped address locked them out until an admin
corrected it (#81).

Keycloak has an action for this, `UPDATE_EMAIL`, on by default since Keycloak 26. With
`verifyEmail` on, it asks for the new address in Keycloak's own pages, sends a link to it,
and changes the email only when the link is followed. A client starts it as an
application-initiated action, by sending the person to the authorization endpoint with
`kc_action=UPDATE_EMAIL`. It works for the signed-in person only: an admin cannot start it
for someone else.

Three ways were considered for a person changing their own email:

- **Keep the API's edit, and send the link at once.** The API would ask Keycloak to send its
  verification mail after the change. The person would learn right away, but the old
  address would still be gone the moment they saved, and a mistyped one would still lock
  them out.
- **Keep the API's edit, and hold the new address in the API until confirmed.** The API
  would need its own tokens, mails and pages for something Keycloak already does.
- **Keycloak's `UPDATE_EMAIL`.** The old address stays, verified, until the new one is
  confirmed, and the API takes no part.

## Decision

**A person changes their own email through Keycloak's `UPDATE_EMAIL` action.** The realm
enables the action. The web starts it from the person's profile. Until the link in the new
address is followed, the previous email is the account's, and signing in with it works. Once
it is followed, the next token carries the new email and the account takes it, as it takes
any profile change from a token (ADR 0014).

Keycloak keeps the new address as pending and does not come back to the app on its own after
saying the link was sent, or after the link is followed. The web client's base URL is a web
route that refreshes the session's tokens and goes on to the account page, so Keycloak's
pages show a link back, and a confirmed email shows at once. It refreshes rather than signs
in again: while a change is pending, signing in shows Keycloak's "update email" page again,
which would greet the person right after they asked for the change. Without the refresh, the
app showed the old email until the access token expired.

While a change is pending, each sign-in shows that page first. From it the person resends
the link, enters another address, or enters their current one to drop the change, and then
goes on. It is one more step, not a lock.

**`updateMyProfile` no longer changes the email.** Its body is `MyProfile`: first and last
name, and an optional `email` kept for the clients that send it back. The current email,
compared ignoring case, is accepted and changes nothing; any other answers 400
`email_change_needs_confirmation`. The field is removed in a later release, by expand and
contract. The 409 `email_already_in_use` it can no longer answer stays listed until then.

**An admin's change of someone else's email is trusted.** `updateAccountProfile` keeps
writing the new address to Keycloak at once, and marks it verified, so the person signs in
with it without a link. An admin changes an email when the person asks, often because they
lost the old mailbox, so a link to either address would not help. The mail ADR 0027 sends
on an admin's change, to the new address and the previous one, stays. An admin's own
email is not changed this way: on their own account, `updateAccountProfile` follows the
rule of `updateMyProfile`, so nobody skips the confirmation by editing themselves as an
admin.

## Consequences

Good:

- Nobody is locked out by their own mistyped address: the old one keeps working until the
  new one is confirmed.
- The API holds no state for pending changes; Keycloak keeps it, its mail and its pages.
- The person learns at once that they have to follow a link, on Keycloak's page.

Bad, and accepted deliberately:

- Changing one's email leaves the app for Keycloak's pages, which look different from it.
- The previous address is not told that the email changed when the person changes it
  themselves; Keycloak does not send that mail. It is told when an admin changes it.
- The app shows the new email only once a token carries it: after the next token refresh,
  within minutes, or signing in again.
- Until the link is followed, each sign-in stops at Keycloak's "update email" page.
- A mistyped address typed by an admin is trusted. The admin sees it in the accounts list,
  and the mail of the change goes to the previous address as well, so it is noticed and
  corrected by an admin.
- Until the deprecated `email` field is removed, the contract carries a field that is only
  accepted when it changes nothing.
