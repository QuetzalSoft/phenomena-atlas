# 0027 - Email is sent over SMTP, through Gmail in deployments and Mailpit locally

- Status: accepted, amended by `0028-email-change-is-confirmed-by-keycloak.md`
- Date: 2026-11-30

## Context

Nothing in the product can send email. Keycloak's realm has no SMTP server, so
self-service registration (issue #32) runs with `verifyEmail` off and "Forgot password"
sends nothing. The API cannot tell anyone that something happened to their account, such as
an admin changing their details (ADR 0014). Issue #45 asks for both, and for the flows to be
testable locally and end to end.

Two senders need mail: Keycloak, which only speaks SMTP, and the API.

The product has no domain of its own that a mail provider can verify. The team tried Resend
first. Without a verified domain, Resend sends only from `onboarding@resend.dev` and only to
the address that owns the Resend account, so a sign-up or a password reset would never reach
anyone else. Gmail needs no domain: an account created for the product sends from its own
address to anyone, once it has an app password.

For the API, two options were considered:

- **A provider's HTTP API, such as Resend's SDK.** It takes an idempotency key, so a
  retried job can never send a mail twice. But Mailpit and other local catchers do not speak it, so local
  development and the tests would need a second adapter, and the one production uses would
  never run before production.
- **SMTP, through `nodemailer`.** Gmail accepts SMTP, as does any other provider and any
  mail catcher. One adapter runs everywhere, and the tests exercise exactly what production
  runs. It has no idempotency key.

## Decision

**Everything that sends mail speaks SMTP.** Keycloak and the API take the same settings:
host, port, TLS mode, user, password and sender.

**Deployments use Gmail.** Host `smtp.gmail.com`, port 465 with TLS (or 587 with
STARTTLS), the Gmail address as the user, and an app password of that account as the
password. The account is one created for the product, never a person's own, with 2-Step
Verification on, which Google requires before it issues an app password. The sender is the
same Gmail address: Gmail replaces any other. The app password is deployment
configuration, never in a repository.

**Local development and the tests use Mailpit.** It catches every message and shows them in
a web interface, so nothing reaches a real inbox. The tests read messages through its HTTP
API.

**The realm reads its SMTP settings from the environment.** `smtpServer` in
`keycloak/phenomena-atlas-realm.json` uses Keycloak's import placeholders, such as
`${SMTP_HOST:mailpit}`, whose defaults point at Mailpit. A deployment sets the variables on
the Keycloak container.

**`verifyEmail` is on**, locally too, so that development behaves like production. The
realm's seeded users have verified addresses, so signing in as them needs no mail.

**The API never sends mail inside a request.** A use case queues a job in the pg-boss queue
`mail`, in its own transaction when it has one (ADR 0018). A worker sends it, and a failure
is retried with backoff. A slow or unreachable mail server never fails or slows a request.

## Consequences

Good:

- One mail path, tested end to end against Mailpit, in the API suite and in the web E2E.
- Changing provider is a configuration change, for Keycloak and for the API.
- A mail exists only if the change that caused it commits.

Bad, and accepted deliberately:

- Without an idempotency key, a job whose message was accepted by the server but which
  failed before recording that (a crash, a lost connection) is retried, and the mail is sent
  twice. This is rare, and a duplicate notification is harmless.
- Signing up locally needs one more step: opening the verification mail in Mailpit.
- The API already marks a changed email as unverified in Keycloak (ADR 0014). With
  `verifyEmail` on, a person whose email changed, by their own edit or an admin's, cannot
  sign in again until they follow the link Keycloak sends to the new address. A session
  already open keeps working. A mistyped address locks the person out until an admin
  corrects it.
- Gmail sends at most about 500 mails a day from one account. That is enough while the
  product is small; past it, mail is refused until the next day.
- Mail comes from a `@gmail.com` address, not from the product's own domain. Moving to a
  provider with a verified domain later, Resend or another, only changes the `SMTP_*`
  settings.
- The app password gives whoever holds it the right to send mail as that account. It is
  revoked from the account's security settings, and replaced, if it leaks.
- Mail goes out with a delay of a few seconds, the time pg-boss takes to pick up the job.
