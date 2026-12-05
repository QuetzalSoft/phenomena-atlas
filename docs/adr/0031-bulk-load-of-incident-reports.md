# 0031 - Analysts load incident reports in bulk from a CSV file, all or nothing

- Status: proposed
- Date: 2026-12-04

## Context

Analysts and admins hold records of incidents that never went through the atlas, such as
the files of a collective or of a public body. Filing them one at a time through the form
(ADR 0013) is not realistic. `roles.md` already gives bulk ingestion to analysts and
admins, and issue #25 left its entry point open. Issue #84 asks for it as a CSV file.

This record covers the load itself. Rebuilding the index history so the loaded past shows
on the timeline is a separate decision with its own record, because a smoothed index
depends on the chain of its earlier computations (ADR 0021, ADR 0023, ADR 0024) and
inserting into the past changes every later step. Until then, a loaded report counts like
any other: from the next computation.

Questions to settle:

- how a file says which region, date and values each report has;
- what happens when some rows are wrong;
- how big a file can be, and whether the load answers at once or later;
- what happens when the same file is sent twice;
- who a loaded report belongs to.

Facts that shape the choice:

- A report already records `occurredOn`, a date, and the API records when it was filed
  separately (ADR 0013). The date that places a loaded report in time is `occurredOn`.
- Characteristics and the options of a choice are identified by a stable `key` (ADR 0012,
  ADR 0019), not by name, and a region by its id, which is never reused (ADR 0011).
  A region's name is written by an admin and can repeat across municipalities.
- Filing a report takes the phenomenon's advisory lock in shared mode, and a computation
  takes it exclusively (ADR 0021).

## Decision

**Analysts and admins load, and only them.** Users and anonymous visitors cannot see the
operation: the API refuses them.

**One file loads reports of one published phenomenon.** `loadIncidentReports`
(`POST /phenomena/{phenomenonId}/incident-report-loads`) takes the file as the body, as
`text/csv`. A loaded report is an ordinary report in every way: the same rules and error
codes as filing one, it counts toward the index from the next computation, it is
immutable, and an admin can remove it.

**The file is UTF-8 CSV, in one fixed format.**

- A header row is required. Its columns are `regionId`, `occurredOn`, optionally
  `description`, and one column named by the key of each active characteristic of the
  phenomenon. Any other column is refused, and every required active characteristic needs
  its column. Their order does not matter.
- Cells are separated by commas, quoted as in RFC 4180, with an optional byte order mark,
  as spreadsheets save them.
- A date is `YYYY-MM-DD`. A number uses a dot as the decimal separator. A yes/no is `true`
  or `false`. A choice is the key of its option. A date characteristic is `YYYY-MM-DD`.
  Locale formats such as `03/12/2026` or `0,5` are refused, so a file reads the same
  whoever saved it.
- An empty cell is no value, which is allowed only for an optional characteristic and for
  the description.
- A region is its `regionId`.

**Two downloads make the format easy to follow.** `getIncidentReportLoadTemplate`
(`GET /phenomena/{phenomenonId}/incident-report-loads/template`, minimum role analyst)
returns the header row for that phenomenon, as CSV. `getRegionReference`
(`GET /region-partition/reference`, public like the partition) returns every region of
the current partition with its id, name and municipality, as CSV, so an analyst can look
up the id of the region they mean.

**All or nothing.** The API validates the whole file before it writes anything. If any
row is wrong it loads nothing and answers 400 `invalid_incident_report_load`, with a list
of problems, each with the row, the column and a code: the codes of filing one report, and
`invalid_region_id` and `invalid_occurred_on` for the two cells filing does not parse. The
list stops at 100 problems and says so. A file the API cannot read as a table, such as a
missing column, answers 400 `invalid_csv_file`.

**Size is limited and the load answers at once.** A file is at most 5 MiB and 10,000
rows, or the API answers 400 `file_too_large` or `too_many_rows`. It writes every report in
one transaction, holding the phenomenon's lock in shared mode as filing does, and answers
201 with the load: its id, the phenomenon, how many reports it added and when.

**The same file is not loaded twice.** The API keeps a SHA-256 of the bytes of each
accepted file, per phenomenon. A file with the same bytes answers 409
`incident_report_load_duplicate`. A refused file leaves no record, so it can be corrected
and sent again.

**A loaded report keeps who loaded it and with which file.** Its author is the account
that loaded it, seen by nobody else (ADR 0013), so abuse can be traced, and the API keeps
the load's id with it. A load record keeps the account, the phenomenon, the hash, the
number of reports and the time. No operation undoes a whole load for now: an admin
removes reports one at a time.

## Consequences

Good:

- A file that loads is a file whose every row was checked: there are no half loads to
  find out about afterwards.
- A region, a characteristic and an option are never matched by a name that can repeat or
  change.
- A person with a spreadsheet can follow the format from the template and the region
  list, without reading the contract.
- A loaded report is not a special case for the index, the map or the roles.

Bad, and accepted deliberately:

- One wrong row refuses the whole file, and the analyst reads the list and sends it
  again.
- A history longer than 10,000 rows takes several files. Each file is different, so the
  duplicate check does not get in the way.
- The duplicate check only catches identical bytes: the same data saved again by another
  program is a different file.
- A loaded report does not change the past of the index. A report about last month counts
  from the next computation, not from last month, until the history rebuild is decided.
- Loaded reports show in the loading account's own list of reports, which can then run to
  thousands of rows.
- There is no way to undo a load as a whole. An admin removes reports one by one, which is
  not practical for a large file, and a later record can add it.
- An analyst can add up to 10,000 reports in one request. Analysts are trusted with it by
  their role (ADR 0009); there is no limit on how many loads they make.
- Locale formats are refused, so an analyst whose spreadsheet saves `0,5` has to change
  the format before saving.
