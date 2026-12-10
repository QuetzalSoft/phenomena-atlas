# 0029 - Subscribers are told by mail when a phenomenon's index worsens in a region

- Status: accepted, amended by `0034-the-previous-computation-is-always-a-baseline.md`
- Date: 2026-12-04
- Amends: `0012-configurable-phenomena.md`, `0023-index-history.md`

## Context

Phenomena Atlas is an early warning system, and the SPMP lists notifications among the goals of
the first delivery that cannot be cut: "notifications of variation are sent to subscribed users
through at least one channel" (SPMP 1.1.1, 5.4 and 6.4). Today a phenomenon's index is recomputed
on its refresh interval (ADR 0015, ADR 0018) and every computation is kept as a snapshot (ADR
0023), but nobody is told when a region gets worse.

Three things have to be settled: what counts as worse enough to tell someone, who is told, and how
often, so that a region that stays bad does not send the same mail on every computation.

What counts as worse depends on the phenomenon. Its index is whatever its weighting function
computes, on a scale only its admin knows (ADR 0022), and for some phenomena a higher index is
better. So the rule is defined per phenomenon, by an admin, in the units of its index.

How far back to compare, and how often to repeat a notification, were weighed separately:

- **Compare with the snapshot exactly one window ago.** Simple, but a peak at that one instant
  hides a real rise, and an index that oscillates is noticed or not by chance.
- **Compare with the best value within the window.** Notices any rise that happened inside the
  window, whatever the index did before it. It needs every snapshot of the window, which the index
  history keeps for 7 days.
- **A cooldown separate from the window.** One more setting for each phenomenon, and one an admin
  has no data to choose. What it adds, repeating a reminder about a region that has not changed, is
  covered by the window itself.

The index history only shows the snapshots of the phenomenon's current revision (ADR 0023). Used
as the baseline, that would leave a phenomenon without notifications for a whole window after any
change to it, a rename included. On the other hand, a computation that starts again from every
report (a new weighting function, a reweighed option, a new partition; ADR 0021) is not comparable
with what came before it, and would notify every region at once if it were compared.

The SRS asked for notifications when a level goes up or down, in the page and by mail (FR11,
FR12). The client agreed to start with what serves an early warning.

## Decision

**Only a worsening is notified, and only by mail.** An improvement is not. Notifications in the
web page, digests and notifying that a region went back to normal are future work.

**A phenomenon may have notification settings.** They are part of the definition, saved under the
same revision and optimistic concurrency as ADR 0012, and handled like the refresh interval and the
color stops: a new phenomenon starts without them and cannot set them on creation, an omitted value
on update keeps the current one, and null turns notifications off. Like the rest of a published
definition, they are public. They hold:

- **Threshold**: how much the index must worsen, in the units of the index. A finite number greater
  than 0.
- **Window**: how far back to compare, in whole minutes, from 5 to 10080 (7 days, what the index
  history keeps whole). It must be at least the refresh interval, or there would be nothing to
  compare with: saving a definition where it is shorter is refused, whichever of the two changed.
- **Floor**, optional: the position of one of the phenomenon's color stops, counted from 0. A region
  is notified only when its new value is at or beyond that stop, so a rise that stays green is not
  notified. Saving a floor that is not a position of the color stops is refused, also when the
  stops change under it.

**Worse means towards the last color stop.** When the stops are increasing, a higher index is
worse; when they are decreasing, a lower one is. Every published phenomenon has stops (ADR 0022),
so every one that is computed has a direction.

**A region worsened when its new value is worse than the best value it had within the window by at
least the threshold**, and it is at or beyond the floor, when there is one. The best value is the
lowest when worse means higher, and the highest otherwise. It is taken from the snapshots of the
phenomenon computed within the window before the new one.

**Only comparable snapshots are compared.** The baseline is read from the snapshots that used the
same partition version and the same weighting key (ADR 0021) as the new one, whatever their
revision. So renaming a phenomenon, moving its stops or editing its notifications does not leave it
without notifications, and a computation that started again from every report is never compared
with the ones before it. Snapshots record their weighting key from now on. Those saved before have
none, and are never used as a baseline. The history the map shows keeps the rule of ADR 0023.

**A region without index is never notified**, and its snapshots without index are left out of the
baseline. A region with no comparable snapshot in the window is not notified either.

**A region is not notified twice for the same worsening.** For each phenomenon and region the API
keeps the value and the time it last notified. After that, the region is notified again only when it
worsens by the threshold beyond that value, or when a whole window has passed and it still meets the
rule. This state is kept per phenomenon and region, not per account, so a check costs the same
whatever the number of subscribers. It is cleared when the partition version or the weighting key
changes, as the values it holds are no longer comparable: it keeps the partition version and the
weighting key it was recorded under, and a state recorded under others counts as no previous alert.

**The check runs after every computation that saves a snapshot.** The calculator queues it in the
same transaction, as a pg-boss job (ADR 0018). There is no schedule of its own: a phenomenon is
checked exactly as often as it is recomputed. A failure of the check is retried like a computation
and never undoes it.

**A check has two steps: detecting, then sending.** The first step records, in one transaction, the
alerts of the snapshot, each with its region, previous value and new value, and updates the state
of each region it alerts. A snapshot whose alerts were already recorded is not checked again, so a
retried check never detects twice. Sending is a second step: it mails, from those recorded alerts,
the accounts not yet recorded for that snapshot. A retried send therefore neither loses alerts nor
repeats them.

**A history rebuild queues no check** (ADR 0032): not for the steps it replays, and not for the
index it writes at the end. Its snapshots record their weighting key like any other, so the next
scheduled computation has comparable snapshots in its window. The state of each region is kept
across a rebuild: what was notified is not notified again unless the region worsens by the
threshold beyond it, or a whole window passes.

**A subscription is one account following one published phenomenon**, in all its regions or in a
chosen list of regions of the current partition. It needs a signed-in account with the role `user`
or above, whose email Keycloak has verified (ADR 0008, ADR 0028), and it is written in the account's
language (ADR 0025).

- "All regions" is stored as such, not as a list, so regions added by a later partition version
  are included.
- A chosen region that a later partition version retires stays in the subscription and produces
  nothing. Moving it to the region that absorbed it is future work.
- An account has at most one subscription per phenomenon; changing it replaces its regions.
- Only its owner sees it. Admins do not.
- Subscribing to a draft or archived phenomenon is refused. When a phenomenon is archived its
  subscriptions are kept, and send nothing because nothing is computed; they resume if it is
  published again.
- Deleting an account deletes its subscriptions and its notification history.
- It has one unsubscribe token, the same in every mail of it. The subscription stores a random
  value, a nonce, created with it and kept when its regions change. The token is the
  subscription's id and an HMAC-SHA256, keyed with a server secret from the API's configuration,
  over that id and the nonce. The API rebuilds it for every mail; nothing stored in the database
  is enough to forge one. Unsubscribing checks the signature and that the subscription still
  exists with that nonce, so deleting the subscription, by its owner, through the link or with
  the account, makes its token useless. Rotating the secret makes every token useless.

**One mail per account and check.** It lists the regions of that account's subscription that
worsened: each with its previous and new value, the time of the computation and a link to the map.
The previous value is always the best value within the window, the baseline that met the rule, also
when a region is notified again: the value it was last notified at only decides whether a mail is
sent, not which values it shows.
It lists at most 10, the worst first, and says how many more there are. It carries a link that
deletes the subscription without signing in: it opens the web page `/unsubscribe?token=<token>`,
with the subscription's signed token, which asks before calling the API. It also links to the
account's notifications page, `/notifications` in the web. Mail goes through the existing SMTP
sender (ADR 0027).

**Each mail is recorded once the SMTP server accepts it, and the record is the account's
notification history.** A mail that is refused is not recorded, so it is not in the history, and a
check retried after a failure sends only to the accounts not yet recorded for that snapshot. The
record holds the account, the phenomenon, the snapshot, when it was sent, and the regions it listed
with their previous and new values. It does not hold the text of the mail. The values are the
public index, so keeping them reveals nothing a visitor cannot see.

**Notifications can be turned off and capped without a release.** Two settings of the API's
configuration, both optional so that no existing setup stops starting:

- `NOTIFICATIONS_ENABLED`, true by default. False turns both checking and sending off.
- `NOTIFICATIONS_DAILY_MAIL_LIMIT`, with a conservative default: how many notification mails the
  API sends per day in the metropolitan area (`America/Mexico_City`). It keeps them from using up
  the SMTP account that also sends account mail (ADR 0027). A mail over the limit is not sent and
  not recorded, and its alerts are not retried.

**The contract gains:**

- `notifications` on the phenomenon and on its change, with the threshold, the window and the
  optional floor;
- `putMySubscription`, `listMySubscriptions` and `deleteMySubscription`, under `/accounts/me`, for
  the signed-in account;
- `unsubscribe`, public, which takes the token of a mail;
- `listMyNotifications`, the signed-in account's notification history, newest first, with the
  cursor pagination of `listMyIncidentReports`.

**The permission matrix gains** following a phenomenon and reading one's own notifications, for
`user` and above, and unsubscribing through a mail's link, for anyone who holds the link.

## Consequences

Good:

- An admin decides per phenomenon what is worth telling, in the units they already use for the
  color stops, with no release of any component.
- Phenomena where a higher index is better notify on the way down, with no setting of their own.
- A region that stays bad is notified again once per window, not on every computation; one that
  keeps getting worse is notified at each further step.
- A rename or a new set of stops does not silence a phenomenon, and starting the index again from
  every report does not notify every region at once.
- The cost of a check does not grow with the number of subscribers, only the mail does.
- An account can see what it was told and when, from data the API keeps anyway.

Bad, and accepted deliberately:

- Only worsening is notified, and only by mail. The SRS asked for both directions and for
  notifications in the page; those are left for a later delivery.
- With a smoothed index, `count` and `sum` measure the reports filed per refresh interval (ADR
  0021), so the index, and with it the meaning of a threshold, changes when the refresh interval
  changes. An admin who changes the interval has to review the threshold.
- After a computation that starts again from every report, and after this is deployed, a
  phenomenon notifies nothing until it has a comparable snapshot within the window.
- Notifications for a phenomenon without smoothing whose function only grows, such as a `count`,
  fire whenever it rises by the threshold and never settle. The editor warns about it; nothing
  forbids it.
- A subscriber of every region of a phenomenon recomputed every few minutes can get a mail per
  computation while different regions worsen in turn. The 10 regions per mail bound its length,
  not how often it comes.
- SMTP accounts limit how many mails a day they send. Past that limit mail is refused and the check
  is retried, then left failed; the account's history records nothing for it.
- Chosen regions retired by a new partition version go silent without telling the subscriber.
- Alerts over the daily mail limit are lost for the accounts that did not get them: they are not
  sent later and are not in their history.
- After a history rebuild that lowered a region's index, the state kept from before can delay its
  next notification by up to one window.
- Rotating the secret that signs the unsubscribe tokens makes the link of every mail already sent
  useless; those subscribers have to sign in to unsubscribe.
- Notification settings add a revision to the phenomenon like any other change, so the history its
  map shows starts again after editing them (ADR 0023), although notifications do not.