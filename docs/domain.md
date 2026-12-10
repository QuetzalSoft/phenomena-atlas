# Domain glossary

The vocabulary of Phenomena Atlas. One term, one meaning, used identically in the
contract, the database, the API, both clients, and in conversation.

When a term here changes, it changes everywhere in the same pull request. A rename that
lands in the API but not in the web interface is how a codebase starts lying.

## Status

This glossary is a skeleton. Filling it is the first real design task, and it should
happen before the first endpoint is written, because the contract depends on it.

## Terms

### Phenomenon

Something the atlas maps, such as gender violence or contaminated water in the
metropolitan area. Each one has its own map, painted by its phenomenon index. It has an
id, a name, a description, a status, a category, a set of characteristics, a weighting
function, a refresh interval, index color stops, a formal complaint and, optionally, index
smoothing and notification settings. The id is a positive
integer assigned by the API that never changes and is never reused.

Phenomena are generic: what is recorded about each one and how its index is computed are
data an admin defines, not code. Two phenomena are the same only if they have the same id.
See ADR 0012.

### Category

A group of phenomena that a map can show together, each phenomenon as one layer of the
same view, such as violence or water. It has an id, a name and a description. Categories
are a closed list that admins keep; a phenomenon refers to its category by id, so renaming
a category renames it everywhere. Names are unique ignoring case, accents and repeated
spaces. Every published or archived phenomenon belongs to exactly one category; a draft
may have none yet. A category can only be deleted while no phenomenon uses it. Not to be
confused with a choice characteristic, which was called a category characteristic before
ADR 0019. See ADR 0020.

### Phenomenon status

Where a phenomenon is in its life. A **draft** is being defined: only admins see it and it
accepts no incident reports. A **published** phenomenon is public and accepts reports. An
**archived** one is hidden from everyone but admins, keeps its reports and accepts no new
ones; it can be published again. Nothing goes back to draft, and only a draft can be
deleted.

### Characteristic

One field that every incident report of a phenomenon carries, such as the number of
victims or the source of the water. It has a key, a label, a description, whether it is
required, whether it is retired, and a characteristic type. The key is how reports and the
weighting function refer to it, and neither the key nor the type ever changes once saved.
A characteristic is never removed, because reports that carry it cannot change; it is
retired instead, which keeps it on those reports but leaves it out of new ones and out of
the weighting function.

### Characteristic type

What kind of value a characteristic holds: a **number** (optionally whole, within a range,
with a unit), **yes/no**, a **choice** among a closed list of options, free **text**, or a
**date**. Number, yes/no and choice characteristics can be used by the weighting function;
text and date characteristics are only recorded. A choice characteristic was called a
category characteristic until ADR 0019; "category" is not a characteristic type.

### Choice option

One of the closed list of values of a choice characteristic. It has a key, a label and a
numeric weight, which is what the option counts as in the weighting function. Like a
characteristic, it is retired rather than removed.

### Weighting function

How the incident reports of a phenomenon become the index of each region. It is an
expression an admin builds from constants, the region's population, aggregates of the
reports filed in the region (how many there are, or the sum, mean, minimum or maximum of
a characteristic) and addition, subtraction, multiplication and division. The region's
population is the only input that does not come from the phenomenon itself. A draft may
hold an incomplete function; a published phenomenon always has a complete one.

### Refresh interval

How often a phenomenon's index is recomputed, in whole minutes, from 5 minutes to 30 days.
A new phenomenon starts with 60. The index is recomputed at least once per interval, and
the map shows the last computed index in between. It is public once the phenomenon is
published. See ADR 0015.

### Index smoothing

How a phenomenon's index forgets old incident reports: a half-life and a rest value, or none.
With none, which a new phenomenon starts with, every computation uses all of the phenomenon's
reports. With smoothing, a computation uses only the reports filed since the previous one,
and blends each region's new value with its previous index, keeping half of the previous
index per half-life elapsed. A region with no new value, such as a mean over no new reports,
drifts towards the rest value. It starts again from every report the first time, after the
region partition changes and after the weighting function, or what it reads of the
characteristics, changes. See ADR 0021 and ADR 0024.

### Index color stops

Where a phenomenon's map turns from green to red: a list of 2 to 7 index values, strictly
increasing, or strictly decreasing when a higher index is better. The first is painted the
greenest, the last the reddest, and those between take evenly spaced colours of one fixed
ramp through yellow. Between stops the colour is interpolated, and an index beyond the first
or the last stop takes its colour. A region with no index is painted apart, never green.
An admin sets them; a draft may have none, a published or archived phenomenon always has
them. See ADR 0022.

### Incident report

An account's statement that something related to one phenomenon happened. It records the
phenomenon it refers to, the account that filed it, when it was filed, the region of the
current partition where the incident took place, the date it happened, an optional
free-text description, and a value for each characteristic of the phenomenon that is not retired. No
exact location is recorded, only the region, so that a report cannot point at a person. It
is accepted as filed, with no review, and cannot be edited or withdrawn; only an admin can
remove one. Individual reports are seen by analysts and admins, without their author, and
by their own author. See `roles.md` and ADR 0013.

### Formal complaint

What a person filing an incident report is told before confirming it: that the report only
feeds the map and does not replace a formal complaint to an authority, and where to make
one. Each phenomenon has its own, written by an admin: a plain-text message and up to 10
contacts, each an institution or service with a label and at least one phone number or
email address. Both may be empty, and then nothing is added to the confirmation. It is
written in one language, like the phenomenon's name and description, and changing it
alone neither recomputes the index nor restarts the index history. See ADR 0030.

### Incident report load

One CSV file of incident reports that an analyst or an admin adds to a published phenomenon in
one request. The API checks every row first and, when any is wrong, writes none. Each row
becomes an ordinary incident report, with the same rules, that counts toward the index from the
next computation, and whose author is the account that loaded it. The API keeps a record of each
accepted load: the account, the phenomenon, a hash of the file, how many reports it added and
when. A file with the same bytes is refused for the same phenomenon a second time. See ADR 0031.

### Phenomenon index

The value the weighting function of a phenomenon gives each region of the current region
partition, from the incident reports filed in that region. It is what the maps paint,
through the phenomenon's index color stops, and everyone can see it, anonymous visitors included. A region where the function is
undefined, such as a division by zero, has no index, which is not the same as an index of
0. It is stored and recomputed in the background (see Index computation), and everyone sees the
last complete computation. A phenomenon with index smoothing blends each computation
with its previous index. Incident reports filed in a region that a later partition version
retired count in the current region that overlaps most with it. See ADR 0016, ADR 0021,
ADR 0022 and ADR 0024.

### Index computation

One run that recomputes a phenomenon's index for every region of the current region
partition, recording when it started and the phenomenon revision and partition version it
used. A published phenomenon gets one once per refresh interval, and soon after it is
published, after any change to it but one to its formal complaint alone, and after the
region partition changes. Until its first
one, a newly published phenomenon has no index. Every computation that changes the index is
also kept in the index history, and then checked for regions that worsened. See ADR 0016,
ADR 0018, ADR 0023 and ADR 0029.

### Index history

The saved computations of a phenomenon's index, which its map can go back to. Every one of the
last 7 days is kept, and before that the last one of each day in the metropolitan area. Only
those made since both the current region partition and the phenomenon's last change, other
than one to its formal complaint alone, are shown, so each is painted on the current regions with the current index color stops. See
ADR 0023.

### Notification settings

When the subscribers of a phenomenon are told that a region got worse: a threshold, a window
and, optionally, a floor. The threshold is how much the index must worsen, in the units of the
index, and is greater than 0. The window is how far back to compare, in whole minutes, from 5
minutes to 7 days, and never shorter than the refresh interval. The floor is the position of
one of the index color stops, counted from 0: with one, a region is notified only when its new
value is at or beyond that stop. A new phenomenon starts without them, and a phenomenon without
them notifies nothing. Like the rest of a published definition, they are public. See ADR 0029.

### Worsening

A region's index moving towards the last index color stop: up when the stops increase, down
when they decrease. A region worsened in a computation when its new value is worse, by at least
the threshold, than the best value it had within the window, and is at or beyond the floor when
there is one. The best value is read only from the snapshots computed with the same partition
version and the same weighting function as the new one, whatever the phenomenon's revision, so
a rename does not stop notifications and an index started again from every report is not
compared with the one before. The last comparable snapshot before the new one also counts when
it is at most one refresh interval older than the window, since a computation never finishes
exactly on schedule. A region with no index, or with nothing to compare with, has not worsened.
Only a worsening is notified; an improvement is not. See ADR 0029 and ADR 0034.

### Index alert

What the API remembers, per phenomenon and region, so that one worsening is not notified twice:
the value and the time it last notified that region. After that, the region is notified again
only when it worsens by the threshold beyond that value, or when a whole window has passed and
it has still worsened. It is kept per region, not per account, and is cleared when the
partition version or the weighting function changes. See ADR 0029.

### Subscription

An account following one published phenomenon, to be told by mail when it worsens, in all its
regions or in a chosen list of regions of the current partition. "All regions" includes those
a later partition version adds; a chosen region that a later version retires stays in the list
and produces nothing. An account has at most one subscription per phenomenon, and only its
owner sees it, not admins. It needs an account whose email the identity provider has verified,
and its mail is written in the account's language. It is deleted by its owner, through the link
in any of its mails, or with its account. See ADR 0029.

### Notification

One mail sent to an account after a computation: the regions of its subscription that worsened,
each with its new value and its previous one, the best it had within the window, at most 10,
the worst first. The API records one once the mail server accepts it, with the phenomenon, the
computation's snapshot, when it was sent and the regions it listed, but not the text of the
mail; a refused mail is not recorded. Those records are the account's notification history,
which only its owner reads. For now notifications are only sent by mail. See ADR 0029.

### Account

A person known to the API. It is created, with the role user, the first time that person
calls the API with a valid token, and is keyed by the identity provider's id for them. It
keeps a copy of their username, name and email from that token, so admins can tell
accounts apart. Credentials are not part of it; they stay in the identity provider.

It also keeps the language its owner prefers, Spanish or English, which is the language of the
mail the API sends to it and the one the web applies when the person is signed in. Only the
owner changes it. See ADR 0025.

### Role

What an account is allowed to do. There are three, in a hierarchy where each includes
the one below it: admin, analyst, user. Every account holds exactly one. The permission
matrix is in `roles.md`.

### Admin

The role that operates and governs the system. It can do everything an analyst can, and
define phenomena, change the region partition, and manage accounts and their roles.

### Analyst

The role that feeds the atlas with data. It can do everything a user can, plus load data
in bulk and read individual incident reports.

### User

The role every new account gets. It browses and queries the atlas and files incident
reports.

### Anonymous visitor

Anyone calling without a valid token. Not a role: it can only browse and query phenomena
and their index.

### Metropolitan area

The part of the world the atlas covers: the municipalities of Guadalajara, Zapopan, San
Pedro Tlaquepaque and Tonalá, in Jalisco. It is the union of their municipality
boundaries.

### Municipality

One of the four municipalities of the metropolitan area, identified by its five-digit
INEGI key (for example `14039` for Guadalajara), with its name and its boundary from
INEGI's census 2020 Marco Geoestadístico. Municipalities are reference data: loaded once,
never edited through the API. See ADR 0010.

### Region

An area of the metropolitan area that the maps paint in its own colour. It has an id, a
name, a population and the municipality it lies in, and its shape is a multipolygon
entirely inside that municipality. The id is a positive integer assigned by the API. It
never changes and is never reused, so it is how anything refers to a region. Names may
repeat. See ADR 0011.

### Region partition

The set of regions that, together, cover the metropolitan area exactly: no two overlap
and no point is left out. Admins change it; everyone can read it. It is always valid,
because the API refuses any change that would break it.

### Partition version

One saved state of the region partition. Every change an admin saves creates the next
version, numbered from 1, recording who saved it, when, and which regions it added,
changed and retired. Versions are immutable and all of them stay readable. Version 1 is
the initial load from the colonias of each municipality.

### (further terms)

> TODO(team): add one section per term as the model takes shape. Likely candidates based
> on the product being an atlas: classification or taxonomy, location, time or period,
> source and evidence, confidence. Do not add a term here until it has a real definition;
> an empty heading is worse than an absent one.

## Naming rules

- English everywhere, including identifiers in the database and the contract.
- Singular for an entity (`phenomenon`), plural for a collection endpoint (`/phenomena`).
- Geometries are not redefined per entity. They come from `contracts/lib/geojson.tsp`.
- The name used in `contracts/main.tsp` wins. If the database or a client disagrees
  with the contract, the contract is right and the other side is a bug.
