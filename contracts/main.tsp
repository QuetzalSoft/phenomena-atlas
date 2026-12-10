// The Phenomena Atlas API contract.
//
// This file is the source of truth. It is written before the code that implements it.
// See ../docs/adr/0002-spec-first-contract.md and ../docs/adr/0003-typespec-authoring-openapi-artifact.md
//
// generated/openapi.yaml is compiled from this file. Never edit the generated document:
// CI recompiles and fails if the two disagree.

import "@typespec/http";
import "@typespec/openapi";
import "@typespec/openapi3";

import "./lib/geojson.tsp";

using Http;
using OpenAPI;

@service(#{ title: "Phenomena Atlas API" })
@info(#{
  version: "0.1.0",
  summary: "The API behind Phenomena Atlas, consumed by the web and mobile clients.",
})
@doc("""
  Every Phenomena Atlas client reaches domain data through this API. No client talks
  to the database directly.
  
  Before 1.0.0 the contract covers accounts and roles, the municipalities and region
  partition of the metropolitan area, the categories phenomena are grouped in, the
  definition of phenomena: their characteristics and their weighting function, and the
  incident reports filed about them.
  """)
// TODO(team): replace with the real environments once hosting is decided.
@server("http://localhost:8000", "Local development")
@useAuth(BearerAuth)
namespace PhenomenaAtlas;

@doc("The error shape returned by every failing request.")
@error
model Error {
  @doc("Stable machine-readable identifier. Clients branch on this, never on message.")
  @example("phenomenon_not_found")
  code: string;

  @doc("Human-readable explanation. Not stable, not for client logic.")
  message: string;

  @doc("Optional structured context. Its shape depends on code.")
  details?: Record<unknown>;
}

model Health {
  status: "ok";
}

@doc("""
  Returns successfully when the service is running. Carries no domain meaning and
  is safe to call without authentication.
  """)
@summary("Liveness probe.")
@route("/health")
@get
@useAuth(NoAuth)
op getHealth(): Health;

// Authorization
//
// Every operation that requires a BearerAuth token also states the minimum role it needs,
// with the `x-minimum-role` extension. Roles form a hierarchy (user < analyst < admin), so
// an account passes when its role is that one or above. The API reads the extension from
// this document and enforces it; no handler decides permissions on its own. An operation
// that requires a token and lacks the extension is a contract bug, and the API refuses to
// serve it. See ../docs/roles.md and ../docs/adr/0009-hierarchical-roles-enforced-by-the-api.md.

@doc("""
  What an account may do. Each role includes everything the role before it can do:
  user, then analyst, then admin.
  """)
enum Role {
  user,
  analyst,
  admin,
}

@doc("""
  A language the product is available in. It is what the web interface and the mail the API
  sends to an account use. See ../docs/adr/0025-language-preference-per-account.md.
  """)
enum Locale {
  es,
  en,
}

@doc("""
  A person known to the API, created the first time they call it with a valid token.
  The profile fields are copied from that token and refreshed when they change. The first
  and last name can also be edited, with `updateMyProfile` and `updateAccountProfile`. The
  email is changed by an admin with `updateAccountProfile`, or by its owner through the
  identity provider, which confirms the new address first.
  """)
model Account {
  @doc("The API's own identifier for the account.")
  @format("uuid")
  id: string;

  @doc("The login name the identity provider reports. Absent until the person first signs in.")
  username?: string;

  @doc("The person's display name, when the identity provider has one.")
  name?: string;

  @doc("The person's first name, when the identity provider has one.")
  firstName?: string;

  @doc("The person's last name, when the identity provider has one.")
  lastName?: string;

  @doc("The person's email address, when the identity provider has one.")
  email?: string;

  role: Role;

  @doc("""
    The language the account's owner prefers. It decides the language of the mail the API
    sends to the account. New accounts start in the language the person was using when they
    first signed in, or in Spanish. Only the owner changes it, with `updateMyLocale`.
    """)
  locale: Locale;

  @doc("When the account was created.")
  createdAt: utcDateTime;
}

@doc("The language an account's owner chooses.")
model AccountLocale {
  locale: Locale;
}

@doc("One page of accounts, oldest first.")
model AccountPage {
  items: Account[];

  @doc("Pass as `cursor` to get the next page. Absent on the last page.")
  nextCursor?: string;
}

@doc("""
  The details of an account that its owner, or an admin, can edit. The display name is
  not one of them: it is the first and last name together. The username is not one
  either: it comes from the identity provider and does not change.
  """)
model AccountProfile {
  @doc("The person's first name, as the identity provider keeps it.")
  @minLength(1)
  @maxLength(100)
  firstName: string;

  @doc("The person's last name, as the identity provider keeps it.")
  @minLength(1)
  @maxLength(100)
  lastName: string;

  @doc("The person's email address.")
  @format("email")
  @maxLength(254)
  email: string;
}

@doc("""
  The details of their own account that a person can edit here: the first and last name.
  Their email is changed through the identity provider, which sends a link to the new
  address and changes it only when that link is followed.
  """)
model MyProfile {
  @doc("The person's first name, as the identity provider keeps it.")
  @minLength(1)
  @maxLength(100)
  firstName: string;

  @doc("The person's last name, as the identity provider keeps it.")
  @minLength(1)
  @maxLength(100)
  lastName: string;

  @doc("""
    Deprecated, to be removed: leave it out. Accepted when it is the account's current
    email, ignoring case, so clients that send it back unchanged keep working. Any other
    address answers 400 `email_change_needs_confirmation` and changes nothing.
    """)
  @format("email")
  @maxLength(254)
  email?: string;
}

@doc("The request does not match the contract. `details` lists what was wrong.")
@error
model BadRequestError {
  @statusCode _: 400;
  ...Error;
}

@doc("The access token is missing, invalid or expired.")
@error
model UnauthorizedError {
  @statusCode _: 401;
  @header("WWW-Authenticate") wwwAuthenticate: "Bearer";
  ...Error;
}

@doc("The caller's role does not allow this operation, or the operation's own rules forbid it.")
@error
model ForbiddenError {
  @statusCode _: 403;
  ...Error;
}

@doc("The resource does not exist.")
@error
model NotFoundError {
  @statusCode _: 404;
  ...Error;
}

@doc("""
  The request conflicts with the current state of the resource: it changed since the
  version the request was based on, or the value asked for is already taken.
  """)
@error
model ConflictError {
  @statusCode _: 409;
  ...Error;
}

@doc("""
  The service could not complete the request right now. Nothing was changed, and the
  request can be tried again.
  """)
@error
model ServiceUnavailableError {
  @statusCode _: 503;
  ...Error;
}

// Municipalities and regions
//
// The metropolitan area is the union of four municipalities. Admins divide it into
// regions, which the maps paint one colour each. The regions always form a full
// partition, and every saved change is a new immutable version. See
// ../docs/adr/0010-region-data-sources.md and ../docs/adr/0011-versioned-region-partition.md.

@doc("A municipality's five-digit INEGI key: state then municipality, e.g. `14039`.")
@pattern("^[0-9]{5}$")
@example("14039")
scalar MunicipalityCode extends string;

@doc("A region's id. Assigned by the API, never changed and never reused.")
@minValue(1)
scalar RegionId extends int32;

model MunicipalityProperties {
  @doc("The municipality's name as INEGI writes it.")
  name: string;
}

@doc("One municipality of the metropolitan area, with its INEGI boundary.")
model Municipality is GeoJson.Feature<
  MunicipalityProperties,
  GeoJson.MultiPolygon
> {
  id: MunicipalityCode;
}

@doc("The four municipalities of the metropolitan area.")
model MunicipalityCollection is GeoJson.FeatureCollection<Municipality>;

model RegionProperties {
  @minLength(1)
  @maxLength(200)
  name: string;

  @doc("How many people live in the region.")
  @minValue(0)
  population: int32;

  @doc("The municipality the region lies entirely inside.")
  municipalityCode: MunicipalityCode;
}

@doc("An area of the metropolitan area that the maps paint in its own colour.")
model Region is GeoJson.Feature<RegionProperties, GeoJson.MultiPolygon> {
  id: RegionId;
}

@doc("""
  The regions of one partition version. Together they cover the metropolitan area
  exactly, with no overlap.
  """)
model RegionPartition is GeoJson.FeatureCollection<Region> {
  @doc("The partition version these regions belong to.")
  @minValue(1)
  version: int32;

  @doc("When that version was saved.")
  createdAt: utcDateTime;
}

@doc("Who saved a partition version.")
model PartitionVersionAuthor {
  @format("uuid")
  id: string;

  username?: string;
  name?: string;
}

@doc("One saved state of the region partition, and what it changed.")
model PartitionVersion {
  @minValue(1)
  number: int32;

  createdAt: utcDateTime;

  @doc("The admin who saved it. Absent for version 1, the initial load.")
  author?: PartitionVersionAuthor;

  @doc("Regions this version created.")
  added: RegionId[];

  @doc("Regions this version renamed, reshaped or gave a new population.")
  changed: RegionId[];

  @doc("Regions this version retired.")
  retired: RegionId[];
}

@doc("One page of partition versions, newest first.")
model PartitionVersionPage {
  items: PartitionVersion[];

  @doc("Pass as `cursor` to get the next page. Absent on the last page.")
  nextCursor?: string;
}

@doc("A region as a change sends it: new when it has no id, an existing region otherwise.")
model RegionDraft {
  @doc("The id of the region to change. Omit it to create a region.")
  id?: RegionId;

  ...RegionProperties;
  geometry: GeoJson.MultiPolygon;
}

@doc("A change to the region partition, applied as a whole or not at all.")
model PartitionChange {
  @doc("The version the change was made against. It must still be the latest.")
  @minValue(1)
  baseVersion: int32;

  @doc("Regions to create or change. Each region appears at most once.")
  regions: RegionDraft[];

  @doc("Regions to retire. Their area must be covered by the regions above.")
  retiredRegionIds: RegionId[];
}

@doc("The municipalities and regions of the metropolitan area.")
namespace Regions {
  @doc("""
    Returns the four municipalities of the metropolitan area with their boundaries.
    """)
  @summary("List municipalities.")
  @route("/municipalities")
  @get
  @useAuth(NoAuth)
  op listMunicipalities(): MunicipalityCollection;

  @doc("""
    Returns every region of the latest partition version. Answers 404 with the code
    `partition_not_loaded` before the initial partition is loaded.
    """)
  @summary("The current region partition.")
  @route("/region-partition")
  @get
  @useAuth(NoAuth)
  op getRegionPartition(): RegionPartition | NotFoundError;

  @doc("""
    Returns the regions of the latest partition version as a CSV table, one row each, with the
    columns `regionId`, `name` and `municipalityCode`. It is what a person looks up a
    region's id in, to fill the `regionId` column of a bulk load of incident reports. Answers
    404 with the code `partition_not_loaded` before the initial partition is loaded.
    """)
  @summary("The regions of the current partition, as CSV.")
  @route("/region-partition/reference")
  @get
  @useAuth(NoAuth)
  op getRegionReference():
    | {
        @header contentType: "text/csv";
        @body reference: string;
      }
    | NotFoundError;

  @doc("Lists the saved partition versions and what each one changed, newest first.")
  @summary("List partition versions.")
  @route("/region-partition/versions")
  @get
  @extension("x-minimum-role", "admin")
  op listPartitionVersions(
    @doc("How many versions to return. Defaults to 50.")
    @query
    @minValue(1)
    @maxValue(200)
    limit?: int32,

    @doc("The `nextCursor` of the previous page.")
    @query
    cursor?: string,
  ):
    | PartitionVersionPage
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError;

  @doc("""
    Returns every region as it was in one partition version. Answers 404 with the code
    `partition_version_not_found` when there is no such version.
    """)
  @summary("A past region partition.")
  @route("/region-partition/versions/{number}")
  @get
  @extension("x-minimum-role", "admin")
  op getPartitionVersion(
    @path
    @minValue(1)
    number: int32,
  ):
    | RegionPartition
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;

  @doc("""
    Saves a change to the region partition as the next version. The change is applied
    atomically and then validated; if any rule fails, nothing is saved.
    
    Errors, each with its own `code`. In `details`, `regionIds` lists the existing regions
    involved, `draftIndexes` the positions in `regions` of new ones, and `geometry` the
    offending area when there is one:
    
    - 400 `empty_change`: no region to create, change or retire.
    - 400 `duplicate_region_in_change`: a region appears more than once.
    - 400 `region_not_found`: an id that does not exist or was already retired.
    - 400 `invalid_geometry`: a geometry that is empty or not valid.
    - 400 `region_crosses_municipality`: a region reaches into another municipality, or
      a changed region moves to another municipality.
    - 400 `region_out_of_area`: a region reaches outside the metropolitan area.
    - 400 `region_overlap`: two regions overlap.
    - 400 `partition_gap`: part of a municipality is left without a region.
    - 409 `partition_version_conflict`: `baseVersion` is no longer the latest version.
    
    Overlaps and gaps under one square metre are tolerated. Coordinates are returned
    exactly as stored, so geometries built from them match their neighbours' borders.
    """)
  @summary("Save a partition version.")
  @route("/region-partition/versions")
  @post
  @extension("x-minimum-role", "admin")
  op savePartitionVersion(@body body: PartitionChange):
    | {
        @statusCode _: 201;
        @body version: PartitionVersion;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | ConflictError;
}

// Categories
//
// Every phenomenon belongs to one category, such as violence or water. A category is
// what a map will offer to show its phenomena as layers of the same view. Categories are a
// closed list that admins keep, and a phenomenon refers to its category by id, so a typo
// cannot create a second category and a rename shows everywhere at once. See
// ../docs/adr/0020-phenomenon-categories.md.

@doc("A category's id. Assigned by the API, never changed and never reused.")
@minValue(1)
scalar CategoryId extends int32;

@doc("What an admin defines about a category.")
model CategoryDefinition {
  @doc("""
    Unique, ignoring case, accents and repeated spaces: `Violencia` and ` violéncia ` are
    the same name. Saved with leading and trailing spaces removed and every run of spaces
    inside it reduced to one.
    """)
  @minLength(1)
  @maxLength(100)
  @pattern("\\S")
  name: string;

  @doc("What the phenomena of the category have in common. May be empty.")
  @maxLength(500)
  description: string;
}

@doc("A group of phenomena that a map can show together, one layer per phenomenon.")
model Category {
  id: CategoryId;
  ...CategoryDefinition;
  createdAt: utcDateTime;
  updatedAt: utcDateTime;
}

@doc("Every category, by name.")
model CategoryList {
  items: Category[];
}

@doc("""
  The categories phenomena are grouped in.
  
  A category whose name another one already has, ignoring case, accents and repeated
  spaces, is refused with 409 and the code `category_name_taken`. `details.categoryId` is
  the id of the category that has it, so that a client can offer that one instead.
  """)
@route("/categories")
namespace Categories {
  @doc("""
    Lists every category by name. Public, so that a map can offer them to anyone. It says
    nothing about the phenomena in each category, so it reveals no draft.
    """)
  @summary("List categories.")
  @get
  @useAuth(NoAuth | BearerAuth)
  op listCategories(): CategoryList;

  @doc("Creates a category.")
  @summary("Create a category.")
  @post
  @extension("x-minimum-role", "admin")
  op createCategory(@body body: CategoryDefinition):
    | {
        @statusCode _: 201;
        @body category: Category;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | ConflictError;

  @doc("""
    Renames a category or changes its description. Every phenomenon in it shows the new
    name, because phenomena refer to it by id. An unknown category answers 404 with the
    code `category_not_found`.
    """)
  @summary("Change a category.")
  @route("/{categoryId}")
  @put
  @extension("x-minimum-role", "admin")
  op updateCategory(
    @path categoryId: CategoryId,
    @body body: CategoryDefinition,
  ):
    | Category
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Deletes a category that no phenomenon uses, whatever the phenomenon's status. One in use
    answers 409 with the code `category_in_use`; an unknown one answers 404 with the code
    `category_not_found`.
    """)
  @summary("Delete a category.")
  @route("/{categoryId}")
  @delete
  @extension("x-minimum-role", "admin")
  op deleteCategory(@path categoryId: CategoryId):
    | {
        @statusCode _: 204;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;
}

// Phenomena
//
// A phenomenon is what one map of the atlas shows, such as gender violence or
// contaminated water. Admins define what every incident report of it records (its
// characteristics) and how the reports in a region become that region's index (its
// weighting function). See ../docs/adr/0012-configurable-phenomena.md.

@doc("A phenomenon's id. Assigned by the API, never changed and never reused.")
@minValue(1)
scalar PhenomenonId extends int32;

@doc("""
  How often, in minutes, the index of a phenomenon is recomputed for every region of the
  current partition. The index is recomputed at least once per interval; between runs, the
  map shows the last computed index. A change takes effect from the next run and does not
  change past values. Public, like the rest of a published definition. From 5 minutes to
  30 days.
  """)
@minValue(5)
@maxValue(43200)
scalar RefreshIntervalMinutes extends int32;

@doc("""
  The half-life of a smoothed index, in minutes: how long it takes an old value to lose half
  of its weight. From 1 minute to 365 days.
  """)
@minValue(1)
@maxValue(525600)
scalar IndexHalfLifeMinutes extends int32;

@doc("""
  How a phenomenon's index forgets old reports. A smoothed recomputation evaluates the
  weighting function over only the reports filed since the previous one, and gives each
  region `(1 - k) * new + k * previous`, where `k = 0.5 ^ (t / halfLifeMinutes)` and `t` is
  the time since the previous computation. So the pace depends on time alone, not on the
  refresh interval. Where the new value is undefined, such as a mean over no new reports, it
  is taken as `restValue`, so the region drifts towards it while nothing is reported; where
  the previous value is undefined, the region takes the new one, and a region with neither
  stays without index. The index is computed from every report, with nothing kept, the first
  time, after the partition changes, and after a change to the weighting function or to what
  it reads of the characteristics.
  """)
model IndexSmoothing {
  halfLifeMinutes: IndexHalfLifeMinutes;

  @doc("The value a region drifts towards while no report is filed in it, such as 0.")
  restValue: float64;
}

@doc("""
  Where a phenomenon's map turns from green to red, as index values. The first stop is
  painted the greenest and the last the reddest, and the stops between them take evenly
  spaced colours of the same fixed ramp, through yellow. Between two stops the colour is
  interpolated; an index beyond the first or the last stop takes its colour. Stops are
  finite and strictly increasing, or strictly decreasing when a higher index is better.
  From 2 to 7 stops.
  """)
@minItems(2)
@maxItems(7)
model IndexColorStops is float64[];

@doc("""
  How far back, in minutes, a region's new index is compared to decide whether it worsened.
  Never shorter than the phenomenon's refresh interval, or there would be nothing to compare
  with. From 5 minutes to 7 days, which is what the index history keeps whole.
  """)
@minValue(5)
@maxValue(10080)
scalar NotificationWindowMinutes extends int32;

@doc("""
  When the subscribers of a phenomenon are told by mail that a region got worse. See
  ../docs/adr/0029-index-worsening-notifications.md.
  
  Worse means towards the last color stop: a higher index when the stops increase, and a lower
  one when they decrease, as for a phenomenon where a higher index is better. A region worsened
  in a computation when its new value is worse than the best value it had within the window by
  at least `threshold`, and is at or beyond the `floorStop` stop when there is one. The best
  value is the lowest when the stops increase and the highest when they decrease. It is read
  only from the computations made within the window with the same partition version and the
  same weighting function as the new one, so a region with nothing to compare with is not
  notified, and neither is a region with no index.
  
  A notified region is not notified again for the same worsening: only once it worsens by
  `threshold` beyond the value it was notified at, or once a whole window has passed and it
  has still worsened. Only a worsening is notified, never an improvement.
  """)
model NotificationSettings {
  @doc("How much the index must worsen, in the units of the index. A finite number greater than 0.")
  @minValueExclusive(0)
  threshold: float64;

  windowMinutes: NotificationWindowMinutes;

  @doc("""
    The position of one of the phenomenon's color stops, counted from 0. When present, a region
    is notified only when its new value is at or beyond that stop: not below it when the stops
    increase, not above it when they decrease. So a rise that stays green is not notified.
    Absent: a worsening is notified at any value.
    """)
  @minValue(0)
  @maxValue(6)
  floorStop?: int32;
}

@doc("""
  A phone number to call, as it is dialled: digits and spaces, with an optional leading `+`
  and country code, such as `073` or `+52 33 3668 2400`. From 3 to 20 characters.
  """)
@pattern("^\\+?[0-9][0-9 ]{1,18}[0-9]$")
scalar ComplaintPhone extends string;

@doc("An email address to write to, such as `denuncias@example.org`.")
@maxLength(254)
@pattern("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")
scalar ComplaintEmail extends string;

@doc("""
  An institution or a service where a formal complaint about a phenomenon can be made, and how
  to reach it. It has at least one phone number or email address.
  """)
model ComplaintContact {
  @doc("Who it is, such as `Línea 103` or `Fiscalía del Estado`.")
  @minLength(1)
  @maxLength(100)
  @pattern("\\S")
  label: string;

  @doc("Shown as links that call them.")
  @maxItems(5)
  phones: ComplaintPhone[];

  @doc("Shown as links that write to them.")
  @maxItems(5)
  emails: ComplaintEmail[];
}

@doc("""
  What the person filing an incident report is told before they confirm it: that a report in
  the atlas does not replace a formal complaint, and where to make one. Written by an admin for
  each phenomenon, in one language, like its name and description. It does not change the map.
  See ../docs/adr/0030-formal-complaint.md.
  """)
model FormalComplaint {
  @doc("""
    Plain text, such as which authority handles complaints about the phenomenon. Line breaks
    are kept. Empty: no message.
    """)
  @maxLength(2000)
  message: string;

  @doc("In the order they are shown. Empty: no contacts.")
  @maxItems(10)
  contacts: ComplaintContact[];
}

@doc("""
  Where a phenomenon is in its life:
  
  - `draft`: being defined. Only admins see it, and it accepts no reports.
  - `published`: public, and accepts reports.
  - `archived`: hidden from everyone but admins. Its reports are kept; it accepts no new ones.
  """)
enum PhenomenonStatus {
  draft,
  published,
  archived,
}

@doc("""
  How a characteristic or a choice option is referred to by reports and by the
  weighting function. Lowercase letters, digits and underscores, starting with a letter.
  It never changes once saved.
  """)
@pattern("^[a-z][a-z0-9_]{0,39}$")
@example("victims")
scalar CharacteristicKey extends string;

@doc("What every characteristic has, whatever its type.")
model CharacteristicFields {
  key: CharacteristicKey;

  @doc("What a person filing a report sees.")
  @minLength(1)
  @maxLength(100)
  label: string;

  @doc("Help shown next to the field when filing a report.")
  @maxLength(500)
  description?: string;

  @doc("Whether a new report must carry a value for it.")
  required: boolean;

  @doc("""
    A retired characteristic is kept on the reports that already carry it, but new
    reports do not carry it and the weighting function cannot use it.
    """)
  retired: boolean;
}

@doc("A number. In the weighting function it counts as its value.")
model NumberCharacteristic {
  type: "number";
  ...CharacteristicFields;

  @doc("Whether only whole numbers are accepted.")
  integer: boolean;

  @doc("The smallest value accepted, when there is one.")
  minimum?: float64;

  @doc("The largest value accepted, when there is one. Not less than `minimum`.")
  maximum?: float64;

  @doc("The unit the value is expressed in, shown next to it.")
  @maxLength(20)
  unit?: string;
}

@doc("Yes or no. In the weighting function, yes counts as 1 and no as 0.")
model BooleanCharacteristic {
  type: "boolean";
  ...CharacteristicFields;
}

@doc("One of a closed list of options. In the weighting function it counts as the chosen option's weight.")
model ChoiceCharacteristic {
  type: "choice";
  ...CharacteristicFields;

  @doc("The options, in the order they are offered. At least one must not be retired.")
  @minItems(1)
  options: ChoiceOption[];
}

@doc("One option of a choice characteristic.")
model ChoiceOption {
  key: CharacteristicKey;

  @minLength(1)
  @maxLength(100)
  label: string;

  @doc("What the option counts as in the weighting function.")
  weight: float64;

  @doc("A retired option is kept on existing reports but not offered for new ones.")
  retired: boolean;
}

@doc("Free text. Recorded with the report, but not usable in the weighting function.")
model TextCharacteristic {
  type: "text";
  ...CharacteristicFields;

  @doc("The longest text accepted, in characters.")
  @minValue(1)
  @maxValue(5000)
  maxLength: int32;
}

@doc("A calendar date. Recorded with the report, but not usable in the weighting function.")
model DateCharacteristic {
  type: "date";
  ...CharacteristicFields;
}

@doc("""
  One field that every incident report of a phenomenon carries. Its key and its type
  never change once saved.
  """)
@discriminated(#{ envelope: "none", discriminatorPropertyName: "type" })
union Characteristic {
  number: NumberCharacteristic,
  boolean: BooleanCharacteristic,
  choice: ChoiceCharacteristic,
  text: TextCharacteristic,
  date: DateCharacteristic,
}

@doc("A constant.")
model WeightingNumber {
  kind: "number";
  value: float64;
}

@doc("The population of the region being computed.")
model WeightingPopulation {
  kind: "population";
}

@doc("""
  How an aggregate combines the reports of a region:
  
  - `count`: how many reports there are. Takes no characteristic.
  - `sum`, `mean`, `min`, `max`: of the values of one characteristic. Reports without a
    value for it are left out.
  """)
enum AggregateFunction {
  count,
  sum,
  mean,
  min,
  max,
}

@doc("""
  A value computed from the reports located in the region. The characteristic must be a
  number, yes/no or choice characteristic that is not retired.
  """)
model WeightingAggregate {
  kind: "aggregate";
  function: AggregateFunction;

  @doc("The characteristic to aggregate. Required for every function but `count`, which takes none.")
  characteristicKey?: CharacteristicKey;
}

enum WeightingOperator {
  add,
  subtract,
  multiply,
  divide,
}

@doc("An arithmetic operation on two expressions: `left` operator `right`.")
model WeightingOperation {
  kind: "operation";
  operator: WeightingOperator;
  left: WeightingExpression;
  right: WeightingExpression;
}

@doc("""
  A part of the function not filled in yet. Allowed only while the phenomenon is a draft,
  so that a function can be saved half-built.
  """)
model WeightingBlank {
  kind: "blank";
}

@doc("""
  The weighting function, as a tree. It is evaluated once per region of the current
  partition, over the reports located in that region. When the result is undefined, such
  as a division by zero or a mean over no values, the region has no index, which is not
  the same as an index of 0. At most 100 nodes and 20 levels deep.
  """)
@discriminated(#{ envelope: "none", discriminatorPropertyName: "kind" })
union WeightingExpression {
  number: WeightingNumber,
  population: WeightingPopulation,
  aggregate: WeightingAggregate,
  operation: WeightingOperation,
  blank: WeightingBlank,
}

@doc("What an admin defines about a phenomenon, but its category.")
model PhenomenonDefinitionFields {
  @minLength(1)
  @maxLength(200)
  name: string;

  @doc("What the phenomenon is and what its map shows.")
  @maxLength(2000)
  description: string;

  @doc("The fields every incident report carries, in the order they are shown. Keys are unique.")
  @maxItems(50)
  characteristics: Characteristic[];

  weightingFunction: WeightingExpression;
}

@doc("What an admin defines about a phenomenon.")
model PhenomenonDefinition {
  ...PhenomenonDefinitionFields;

  @doc("""
    The category the phenomenon belongs to. A draft may have none; a published or archived
    phenomenon always has one.
    """)
  categoryId?: CategoryId;
}

@doc("Something the atlas maps, with the fields its reports carry and how its index is computed.")
model Phenomenon {
  id: PhenomenonId;
  ...PhenomenonDefinition;

  @doc("A new phenomenon starts with 60.")
  refreshIntervalMinutes: RefreshIntervalMinutes;

  @doc("Null: the index is not smoothed, and is computed from every report each time. A new phenomenon starts with null.")
  indexSmoothing: IndexSmoothing | null;

  @doc("Null: none yet, which only a draft may have. A new phenomenon starts with null.")
  indexColorStops: IndexColorStops | null;

  @doc("Null: nobody is told when a region worsens. A new phenomenon starts with null.")
  notifications: NotificationSettings | null;

  @doc("A new phenomenon starts with an empty message and no contacts.")
  formalComplaint: FormalComplaint;

  status: PhenomenonStatus;

  @doc("Grows by one on every change. Send it back as `baseRevision` to change the phenomenon.")
  @minValue(1)
  revision: int32;

  createdAt: utcDateTime;
  updatedAt: utcDateTime;
}

@doc("The phenomena the caller can see, by name.")
model PhenomenonList {
  items: Phenomenon[];
}

@doc("""
  A new definition for an existing phenomenon. It replaces the previous one as a whole,
  except that an omitted categoryId, refreshIntervalMinutes, indexSmoothing, indexColorStops,
  notifications or formalComplaint keeps its current value. A change to nothing but the formal
  complaint does not recompute the index, and does not restart its history.
  """)
model PhenomenonChange {
  @doc("The revision the change was made against. It must still be the latest.")
  @minValue(1)
  baseRevision: int32;

  ...PhenomenonDefinitionFields;

  @doc("""
    Omitted: the current category is kept, so a client that does not know this field cannot
    clear it. `null`: the phenomenon is left without a category, which only a draft may be.
    """)
  categoryId?: CategoryId | null;

  @doc("Omitted: the current interval is kept, so a client that does not know this field cannot reset it.")
  refreshIntervalMinutes?: RefreshIntervalMinutes;

  @doc("Omitted: the current smoothing is kept, so a client that does not know this field cannot reset it. Null stops smoothing.")
  indexSmoothing?: IndexSmoothing | null;

  @doc("""
    Omitted: the current stops are kept, so a client that does not know this field cannot
    clear them. `null`: the phenomenon is left without stops, which only a draft may be.
    """)
  indexColorStops?: IndexColorStops | null;

  @doc("""
    Omitted: the current notification settings are kept, so a client that does not know this
    field cannot clear them. `null`: notifications are turned off, and nobody is told when a
    region worsens.
    """)
  notifications?: NotificationSettings | null;

  @doc("""
    Omitted: the current formal complaint is kept, so a client that does not know this field
    cannot clear it. To remove it, send an empty message and no contacts.
    """)
  formalComplaint?: FormalComplaint;
}

@doc("A change of a phenomenon's status.")
model PhenomenonStatusChange {
  @doc("The revision the change was made against. It must still be the latest.")
  @minValue(1)
  baseRevision: int32;

  status: PhenomenonStatus;
}

@doc("One region's value in a phenomenon index.")
model RegionIndex {
  regionId: RegionId;

  @doc("""
    Null: the weighting function is undefined in this region, such as a division by zero
    or a mean over no values. Not the same as 0.
    """)
  value: float64 | null;
}

@doc("""
  The last complete computation of a phenomenon's index, one value per region of the
  partition version it used.
  """)
model PhenomenonIndex {
  phenomenonId: PhenomenonId;

  @doc("When the computation started.")
  computedAt: utcDateTime;

  @doc("""
    The revision of the phenomenon it used. A change to nothing but the formal complaint does
    not need a new computation, so the phenomenon's `revision` may have moved past it.
    """)
  @minValue(1)
  phenomenonRevision: int32;

  @doc("""
    The version of the region partition it used. Right after the partition changes it may
    be older than the current one until the next computation, so a client matches regions
    by id and treats a current region with no entry as having no index.
    """)
  @minValue(1)
  partitionVersion: int32;

  regions: RegionIndex[];
}

@doc("An index snapshot's id, assigned by the API. Never changes and is never reused.")
@minValue(1)
scalar IndexSnapshotId extends int32;

@doc("One saved computation of a phenomenon's index, by when it was made.")
model IndexSnapshotSummary {
  snapshotId: IndexSnapshotId;

  @doc("When the computation started.")
  computedAt: utcDateTime;
}

@doc("""
  Where a phenomenon's index history stands against the reports loaded from the past:
  `up_to_date` when nothing is waiting, `waiting` when a rebuild has been asked for and has not
  started, `running` while it replays.
  """)
enum IndexHistoryRebuildState {
  upToDate: "up_to_date",
  waiting: "waiting",
  running: "running",
}

@doc("Whether a phenomenon's index history is up to date with the reports loaded from the past.")
model IndexHistoryRebuild {
  state: IndexHistoryRebuildState;

  @doc("""
    The first day the rebuild covers. Present when `state` is `waiting` or `running`, absent
    when it is `up_to_date`.
    """)
  from?: plainDate;
}

@doc("""
  The saved computations of a phenomenon's index that its map can go back to. Only those made,
  or rebuilt, under the current region partition and the phenomenon's current definition count,
  so every one of them is painted on the current regions with the current color stops. Each
  computation of the last 7 days is kept; before that, the last one of each day in the
  metropolitan area. A load of reports from the past rebuilds the history from their date (see
  `getIndexHistoryRebuild`), and what it rebuilds is shown from that date. A change to nothing
  but the phenomenon's formal complaint does not count as a change of its definition, because it
  does not change the map.
  """)
model PhenomenonIndexHistory {
  @doc("""
    Where the history starts: the earliest computation from which every later one was made, or
    rebuilt, under the current partition and the phenomenon's current definition. Without a
    rebuild, the later of the current partition's `createdAt` and the phenomenon's last change,
    other than one to its formal complaint alone. So it may be earlier than the phenomenon's
    `updatedAt`.
    """)
  since: utcDateTime;

  @doc("Oldest first. The latest computation is also the phenomenon's index.")
  items: IndexSnapshotSummary[];
}

@doc("""
  Phenomena and their definitions.
  
  A definition is refused with 400 and its own `code` when it breaks a rule. `details.path`
  is a JSON Pointer into the request body to the part at fault, such as
  `/characteristics/2/options/0` or `/weightingFunction/left/right`:
  
  - `duplicate_characteristic_key`: two characteristics share a key.
  - `duplicate_choice_option_key`: two options of one choice characteristic share a key.
  - `choice_without_options`: every option of a choice characteristic is retired.
  - `invalid_number_range`: `minimum` is greater than `maximum`.
  - `characteristic_removed`: a saved characteristic is missing. Retire it instead.
  - `choice_option_removed`: a saved option is missing. Retire it instead.
  - `characteristic_type_changed`: a saved characteristic has a different type.
  - `unknown_characteristic`: the function refers to a key no characteristic has.
  - `characteristic_retired`: the function uses a retired characteristic.
  - `characteristic_not_aggregable`: the function aggregates a text or date characteristic.
  - `invalid_aggregate`: `count` with a characteristic, or another function without one.
  - `weighting_function_too_large`: more than 100 nodes or more than 20 levels.
  - `incomplete_weighting_function`: a blank in the function of a phenomenon that is, or
    is being, published.
  - `unknown_category`: `categoryId` is not the id of a category. `details.path` is
    `/categoryId`.
  - `phenomenon_without_category`: a published or archived phenomenon left without a
    category. `details.path` is `/categoryId`.
  - `invalid_index_color_stops`: the stops are neither strictly increasing nor strictly
    decreasing. `details.path` is `/indexColorStops`.
  - `phenomenon_without_index_color_stops`: a published or archived phenomenon left
    without stops. `details.path` is `/indexColorStops`.
  - `notification_window_too_short`: the notification window is shorter than the refresh
    interval. `details.path` is `/refreshIntervalMinutes` when the change moves the interval
    and keeps the window, and `/notifications/windowMinutes` otherwise.
  - `invalid_notification_floor`: `floorStop` is not the position of one of the phenomenon's
    color stops, including when it has none. `details.path` is `/indexColorStops` when the
    change sets new stops and keeps the floor, and `/notifications/floorStop` otherwise.
  - `complaint_contact_without_way`: a formal complaint contact has no phone number and no
    email address. `details.path` is `/formalComplaint/contacts/2`, for example.
  """)
@route("/phenomena")
namespace Phenomena {
  @doc("""
    Lists phenomena by name. Admins see every phenomenon and can filter by status; anyone
    else, signed in or not, sees only published ones, and asking for another status
    answers 403 with the code `forbidden`.
    """)
  @summary("List phenomena.")
  @get
  @useAuth(NoAuth | BearerAuth)
  op listPhenomena(
    @doc("Only phenomena with this status.")
    @query
    status?: PhenomenonStatus,
  ): PhenomenonList | BadRequestError | ForbiddenError;

  @doc("""
    Returns one phenomenon. Drafts and archived phenomena are visible to admins only;
    for anyone else the API answers 404 with the code `phenomenon_not_found`, as it does
    when there is no such phenomenon.
    """)
  @summary("A phenomenon.")
  @route("/{phenomenonId}")
  @get
  @useAuth(NoAuth | BearerAuth)
  op getPhenomenon(@path phenomenonId: PhenomenonId):
    | Phenomenon
    | BadRequestError
    | NotFoundError;

  @doc("""
    Creates a phenomenon as a draft, at revision 1. A new phenomenon usually starts with
    no characteristics and a `blank` weighting function. It starts with a refresh interval
    of 60 minutes, an index that is not smoothed and no notifications, all changed by
    updating the phenomenon.
    """)
  @summary("Create a phenomenon.")
  @post
  @extension("x-minimum-role", "admin")
  op createPhenomenon(@body body: PhenomenonDefinition):
    | {
        @statusCode _: 201;
        @body phenomenon: Phenomenon;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError;

  @doc("""
    Replaces a phenomenon's definition. Characteristics and options already saved must
    all be sent again, with the same key and type: they are retired, never removed.
    Answers 409 with the code `phenomenon_revision_conflict` when `baseRevision` is no
    longer the latest revision.
    """)
  @summary("Change a phenomenon.")
  @route("/{phenomenonId}")
  @put
  @extension("x-minimum-role", "admin")
  op updatePhenomenon(
    @path phenomenonId: PhenomenonId,
    @body body: PhenomenonChange,
  ):
    | Phenomenon
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Publishes, archives or republishes a phenomenon. A draft can be published, a
    published phenomenon archived, and an archived one published again; nothing goes
    back to draft. Errors:
    
    - 400 `incomplete_weighting_function`: publishing a function with a blank.
    - 400 `phenomenon_without_category`: publishing a phenomenon that has no category.
    - 400 `phenomenon_without_index_color_stops`: publishing a phenomenon that has no
      index color stops.
    - 409 `invalid_status_transition`: any other change of status.
    - 409 `phenomenon_revision_conflict`: `baseRevision` is no longer the latest revision.
    """)
  @summary("Change a phenomenon's status.")
  @route("/{phenomenonId}/status")
  @put
  @extension("x-minimum-role", "admin")
  op changePhenomenonStatus(
    @path phenomenonId: PhenomenonId,
    @body body: PhenomenonStatusChange,
  ):
    | Phenomenon
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Deletes a draft. A phenomenon that was ever published may have reports, so it can only
    be archived: deleting one answers 409 with the code `phenomenon_not_draft`.
    """)
  @summary("Delete a draft phenomenon.")
  @route("/{phenomenonId}")
  @delete
  @extension("x-minimum-role", "admin")
  op deletePhenomenon(@path phenomenonId: PhenomenonId):
    | {
        @statusCode _: 204;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Returns the last complete computation of a phenomenon's index, which is what its map
    paints. Visible like the phenomenon itself: for a phenomenon the caller cannot see the
    API answers 404 with the code `phenomenon_not_found`. Before its first computation it
    answers 404 with the code `index_not_computed`.
    """)
  @summary("A phenomenon's index.")
  @route("/{phenomenonId}/index")
  @get
  @useAuth(NoAuth | BearerAuth)
  op getPhenomenonIndex(@path phenomenonId: PhenomenonId):
    | PhenomenonIndex
    | BadRequestError
    | NotFoundError;

  @doc("""
    Lists the saved computations of a phenomenon's index that its map can go back to. Visible
    like the phenomenon itself: for a phenomenon the caller cannot see the API answers 404 with
    the code `phenomenon_not_found`. A phenomenon with none answers an empty list.
    """)
  @summary("A phenomenon's index history.")
  @route("/{phenomenonId}/index/history")
  @get
  @useAuth(NoAuth | BearerAuth)
  op getPhenomenonIndexHistory(@path phenomenonId: PhenomenonId):
    | PhenomenonIndexHistory
    | BadRequestError
    | NotFoundError;

  @doc("""
    Returns one saved computation of a phenomenon's index, as the index was right after it.
    Visible like the phenomenon itself: for a phenomenon the caller cannot see the API answers
    404 with the code `phenomenon_not_found`. A snapshot that does not exist, belongs to another
    phenomenon or is no longer in its history answers 404 with the code
    `index_snapshot_not_found`.
    """)
  @summary("A phenomenon's index at a past computation.")
  @route("/{phenomenonId}/index/history/{snapshotId}")
  @get
  @useAuth(NoAuth | BearerAuth)
  op getPhenomenonIndexSnapshot(
    @path phenomenonId: PhenomenonId,
    @path snapshotId: IndexSnapshotId,
  ): PhenomenonIndex | BadRequestError | NotFoundError;

  @doc("""
    Tells whether a phenomenon's index history is up to date with the reports loaded from the
    past. Loading reports older than the last computation asks for a rebuild of the history
    from the earliest of their days, at most a year back, which runs in the background, one at
    a time for each phenomenon. Several loads in a row ask for one rebuild. For a phenomenon the
    caller cannot see the API answers 404 with the code `phenomenon_not_found`. See
    ../docs/adr/0032-index-history-rebuild-after-a-bulk-load.md.
    """)
  @summary("The state of a phenomenon's index history rebuild.")
  @route("/{phenomenonId}/index/history-rebuild")
  @get
  @extension("x-minimum-role", "analyst")
  op getIndexHistoryRebuild(@path phenomenonId: PhenomenonId):
    | IndexHistoryRebuild
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;
}

// Incident reports
//
// Any signed-in account files reports about a published phenomenon. A report is accepted
// as filed and never changes. It records a region and a date, never a point or a time, and
// its author is returned to nobody but that author. An analyst or an admin can also load many
// reports at once from a CSV file, all or nothing. See ../docs/adr/0013-incident-reports.md and
// ../docs/adr/0031-bulk-load-of-incident-reports.md.

@doc("An incident report's identifier, assigned by the API. Never changes and is never reused.")
@minValue(1)
scalar IncidentReportId extends int32;

@doc("""
  The value a report gives one characteristic, by the characteristic's type: a number for
  `number`, `true` or `false` for `boolean`, the key of an active option for `choice`,
  the text itself for `text`, and a `YYYY-MM-DD` date for `date`.
  """)
union CharacteristicValue {
  number: float64,
  boolean: boolean,
  string: string,
}

@doc("What a person states when filing an incident report.")
model IncidentReportDraft {
  @doc("The region of the current partition where the incident took place.")
  regionId: RegionId;

  @doc("The day the incident took place, in the metropolitan area. Not later than today.")
  occurredOn: plainDate;

  @doc("""
    What happened, in the reporter's words. Optional: free text is where a reporter is most
    likely to identify someone, so it is never asked for (ADR 0013). Left out when empty.
    """)
  @minLength(1)
  @maxLength(2000)
  description?: string;

  @doc("""
    One value per characteristic, keyed by the characteristic's key. Every required active
    characteristic needs one; an optional one is left out when it has no value.
    """)
  values: Record<CharacteristicValue>;
}

@doc("An incident report as filed. It never carries its author.")
model IncidentReport {
  id: IncidentReportId;
  phenomenonId: PhenomenonId;

  @doc("The phenomenon's name, so that a report can be shown without reading its phenomenon.")
  phenomenonName: string;

  ...IncidentReportDraft;

  @doc("The region's name in its latest state, which may belong to an earlier partition version.")
  regionName: string;

  @doc("When the report was filed.")
  createdAt: utcDateTime;
}

@doc("One page of incident reports, most recently filed first.")
model IncidentReportPage {
  items: IncidentReport[];

  @doc("Pass as `cursor` to get the next page. Absent on the last page.")
  nextCursor?: string;
}

@doc("An incident report load's identifier, assigned by the API. Never reused.")
@minValue(1)
scalar IncidentReportLoadId extends int32;

@doc("A bulk load of incident reports that the API accepted: every row of its file was written.")
model IncidentReportLoad {
  id: IncidentReportLoadId;
  phenomenonId: PhenomenonId;

  @doc("How many incident reports the file added.")
  @minValue(1)
  reportCount: int32;

  @doc("When the load was accepted.")
  createdAt: utcDateTime;
}

@doc("""
  Filing and reading incident reports.
  
  A report is refused with 400 and its own `code` when it breaks a rule. `details.path` is a
  JSON Pointer into the request body to the value at fault, such as `/values/victims`:
  
  - `region_not_found`: the region is not part of the current partition.
  - `occurred_in_future`: `occurredOn` is later than today in the metropolitan area.
  - `missing_characteristic_value`: a required active characteristic has no value.
  - `unknown_characteristic`: no characteristic of the phenomenon has that key.
  - `characteristic_retired`: the characteristic is retired and takes no new values.
  - `invalid_characteristic_value`: the value's type does not match the characteristic, a
    whole number has decimals, a text is empty, or a date is not a valid `YYYY-MM-DD`.
  - `number_out_of_range`: a number is below the minimum or above the maximum.
  - `text_too_long`: a text is longer than the characteristic's maximum length.
  - `unknown_choice_option`: no option of the choice characteristic has that key.
  - `choice_option_retired`: the option is retired and takes no new reports.
  """)
namespace IncidentReports {
  @doc("""
    Files an incident report about a phenomenon. Only a published phenomenon accepts them:
    for a phenomenon the caller cannot see the API answers 404 with the code
    `phenomenon_not_found`, and for a draft or an archived one an admin can see it answers
    409 with the code `phenomenon_not_accepting_reports`.
    """)
  @summary("File an incident report.")
  @route("/phenomena/{phenomenonId}/incident-reports")
  @post
  @extension("x-minimum-role", "user")
  op fileIncidentReport(
    @path phenomenonId: PhenomenonId,
    @body body: IncidentReportDraft,
  ):
    | {
        @statusCode _: 201;
        @body report: IncidentReport;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Lists the reports of a phenomenon, most recently filed first, without their authors.
    Every filter is optional, and the ones given combine. A cursor is only valid with the
    filters of the request that returned it.
    
    When both dates are given, `occurredFrom` must be earlier than `occurredBefore`, or the
    API answers 400 with the code `invalid_date_range`. An unknown phenomenon answers 404
    with the code `phenomenon_not_found`.
    """)
  @summary("List the incident reports of a phenomenon.")
  @route("/phenomena/{phenomenonId}/incident-reports")
  @get
  @extension("x-minimum-role", "analyst")
  op listPhenomenonIncidentReports(
    @path phenomenonId: PhenomenonId,

    @doc("How many reports to return. Defaults to 50.")
    @query
    @minValue(1)
    @maxValue(200)
    limit?: int32,

    @doc("The `nextCursor` of the previous page.")
    @query
    cursor?: string,

    @doc("Only reports filed in this region.")
    @query
    regionId?: RegionId,

    @doc("Only incidents that took place on or after this day.")
    @query
    occurredFrom?: plainDate,

    @doc("Only incidents that took place before this day. Together with `occurredFrom`, a half-open range.")
    @query
    occurredBefore?: plainDate,
  ):
    | IncidentReportPage
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;

  @doc("""
    Lists the reports the caller filed, most recently filed first. A cursor is only valid
    with the filters of the request that returned it.
    """)
  @summary("List my incident reports.")
  @route("/accounts/me/incident-reports")
  @get
  @extension("x-minimum-role", "user")
  op listMyIncidentReports(
    @doc("How many reports to return. Defaults to 50.")
    @query
    @minValue(1)
    @maxValue(200)
    limit?: int32,

    @doc("The `nextCursor` of the previous page.")
    @query
    cursor?: string,

    @doc("Only reports about this phenomenon.")
    @query
    phenomenonId?: PhenomenonId,
  ): IncidentReportPage | BadRequestError | UnauthorizedError | ForbiddenError;

  @doc("""
    Returns the header row of the CSV file that `loadIncidentReports` takes for this
    phenomenon, as CSV with no data rows: `regionId`, `occurredOn`, `description`, then the
    key of each active characteristic. An unknown phenomenon answers 404 with the code
    `phenomenon_not_found`.
    """)
  @summary("The CSV template for loading incident reports.")
  @route("/phenomena/{phenomenonId}/incident-report-loads/template")
  @get
  @extension("x-minimum-role", "analyst")
  op getIncidentReportLoadTemplate(@path phenomenonId: PhenomenonId):
    | {
        @header contentType: "text/csv";
        @body template: string;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;

  @doc("""
    Loads many incident reports about one phenomenon from a CSV file, all or nothing: the
    whole file is checked first, and when any row is wrong nothing is written. A loaded report
    is an ordinary one, with the same rules and the same error codes as `fileIncidentReport`,
    and counts toward the index from the next computation. Its author is the caller.
    
    The file is UTF-8 text, at most 5 MiB and 10,000 data rows, with a header row. The header
    has the columns `regionId`, `occurredOn`, optionally `description`, and one column named
    by the key of each active characteristic, in any order; any other column is refused, and
    every required active characteristic needs its column. Cells are separated by commas and
    quoted as in RFC 4180. A date is `YYYY-MM-DD`, a number uses a dot for its decimals, a
    yes/no is `true` or `false` and a choice is the key of its option. An empty cell is no
    value, allowed only for an optional characteristic and for the description.
    `getIncidentReportLoadTemplate` and `getRegionReference` give the header and the ids.
    
    Unknown phenomenon: 404 `phenomenon_not_found`. A phenomenon that is not published: 409
    `phenomenon_not_accepting_reports`. A file with the same bytes as one already loaded into
    the phenomenon: 409 `incident_report_load_duplicate`. A file that is not a table of the
    shape above, such as a missing or unknown column, a row with the wrong number of cells or
    no rows at all: 400 `invalid_csv_file`. Too big: 400 `file_too_large` or `too_many_rows`.
    
    A file with wrong rows answers 400 `invalid_incident_report_load`. Its `details.problems`
    lists them, at most 100, each with the `row` (the line of the file, the header being line
    1), the `column` and a `code`: any of those of `fileIncidentReport`, or
    `invalid_region_id` when `regionId` is not a whole number, or `invalid_occurred_on` when
    `occurredOn` is not a `YYYY-MM-DD` date. `details.truncated` is `true` when there were
    more.
    """)
  @summary("Load incident reports from a CSV file.")
  @route("/phenomena/{phenomenonId}/incident-report-loads")
  @post
  @extension("x-minimum-role", "analyst")
  op loadIncidentReports(
    @path phenomenonId: PhenomenonId,
    @header contentType: "text/csv",
    @body file: string,
  ):
    | {
        @statusCode _: 201;
        @body load: IncidentReportLoad;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Removes a report, for abuse or to erase personal data. It is the only way a report stops
    counting. An unknown report answers 404 with the code `incident_report_not_found`.
    """)
  @summary("Remove an incident report.")
  @route("/incident-reports/{incidentReportId}")
  @delete
  @extension("x-minimum-role", "admin")
  op removeIncidentReport(@path incidentReportId: IncidentReportId):
    | {
        @statusCode _: 204;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;
}

// Subscriptions and notifications
//
// A signed-in account follows a published phenomenon, in all its regions or in some, and is
// told by mail when one of them worsens, by the rule of the phenomenon's notification settings.
// Each mail is recorded, and those records are the account's notification history. See
// ../docs/adr/0029-index-worsening-notifications.md.

@doc("""
  Chosen regions of the current partition, at least one. A region listed twice counts once. A
  region that a later partition version retires stays in the list and produces nothing.
  """)
@minItems(1)
model SubscriptionRegionIds is RegionId[];

@doc("""
  Which regions of a phenomenon a subscription follows: `"all"`, every region, including those
  a later partition version adds, or a list of region ids.
  """)
union SubscriptionRegions {
  all: "all",
  regionIds: SubscriptionRegionIds,
}

@doc("What an account chooses when it follows a phenomenon.")
model SubscriptionChange {
  regions: SubscriptionRegions;
}

@doc("An account following one phenomenon. Only its owner sees it.")
model Subscription {
  phenomenonId: PhenomenonId;

  @doc("The phenomenon's name, so that a subscription can be shown without reading its phenomenon.")
  phenomenonName: string;

  regions: SubscriptionRegions;

  @doc("When the account started following the phenomenon.")
  createdAt: utcDateTime;

  @doc("When its regions were last changed. The same as `createdAt` until then.")
  updatedAt: utcDateTime;
}

@doc("The caller's subscriptions, by phenomenon name.")
model SubscriptionList {
  items: Subscription[];
}

@doc("The token of the unsubscribe link in a notification mail.")
model Unsubscription {
  @doc("""
    Taken from the link as it is. Each subscription has one token, the same in all its mails,
    valid until the subscription is deleted or the secret that signs it changes.
    """)
  @minLength(1)
  @maxLength(256)
  token: string;
}

@doc("One region listed in a notification.")
model NotificationRegion {
  regionId: RegionId;

  @doc("""
    The best value the region had within the window: the baseline its new value met the rule
    against. Always that one, also when the region is notified again; the value it was last
    notified at only decides whether a mail is sent, not which values it shows.
    """)
  previousValue: float64;

  @doc("The region's value in the computation that was notified.")
  newValue: float64;
}

@doc("""
  One mail sent to the caller, recorded once the mail server accepted it. A refused mail is not
  recorded. The text of the mail is not kept.
  """)
model Notification {
  phenomenonId: PhenomenonId;

  @doc("The phenomenon's current name.")
  phenomenonName: string;

  @doc("""
    The computation that was notified. It may no longer be in the phenomenon's index history,
    which keeps only what its map can show.
    """)
  snapshotId: IndexSnapshotId;

  @doc("When that computation started.")
  computedAt: utcDateTime;

  @doc("When the mail was sent.")
  sentAt: utcDateTime;

  @doc("The regions the mail listed, in its order, the worst first. At most 10.")
  @minItems(1)
  @maxItems(10)
  regions: NotificationRegion[];
}

@doc("One page of notifications, most recently sent first.")
model NotificationPage {
  items: Notification[];

  @doc("Pass as `cursor` to get the next page. Absent on the last page.")
  nextCursor?: string;
}

@doc("""
  Following phenomena and reading what was notified.
  
  A subscription is refused with 400 and its own `code` when it breaks a rule. `details.path`
  is a JSON Pointer into the request body to the value at fault, such as `/regions/2`:
  
  - `region_not_found`: the region is not part of the current partition.
  """)
namespace Notifications {
  @doc("""
    Follows a phenomenon, or changes which of its regions the caller follows. An account has
    at most one subscription per phenomenon, so this creates it or replaces its regions, and
    answers the subscription either way. Changing the regions keeps the link of its mails.
    
    Only a published phenomenon can be followed: for a phenomenon the caller cannot see the API
    answers 404 with the code `phenomenon_not_found`, and for a draft or an archived one an
    admin can see it answers 409 with the code `phenomenon_not_accepting_subscriptions`. An
    account without an email the identity provider has verified answers 403 with the code
    `email_not_verified`.
    """)
  @summary("Follow a phenomenon.")
  @route("/accounts/me/subscriptions/{phenomenonId}")
  @put
  @extension("x-minimum-role", "user")
  op putMySubscription(
    @path phenomenonId: PhenomenonId,
    @body body: SubscriptionChange,
  ):
    | Subscription
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError;

  @doc("""
    Lists the caller's subscriptions by phenomenon name. A subscription to a phenomenon the
    caller cannot see, because it was archived, is kept but not listed; it is listed again,
    and sends mail again, when the phenomenon is published again.
    """)
  @summary("List my subscriptions.")
  @route("/accounts/me/subscriptions")
  @get
  @extension("x-minimum-role", "user")
  op listMySubscriptions():
    | SubscriptionList
    | UnauthorizedError
    | ForbiddenError;

  @doc("""
    Stops following a phenomenon, whatever its status. The link of its mails stops working.
    When the caller does not follow it, the API answers 404 with the code
    `subscription_not_found`.
    """)
  @summary("Stop following a phenomenon.")
  @route("/accounts/me/subscriptions/{phenomenonId}")
  @delete
  @extension("x-minimum-role", "user")
  op deleteMySubscription(@path phenomenonId: PhenomenonId):
    | {
        @statusCode _: 204;
      }
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;

  @doc("""
    Deletes the subscription whose token a notification mail carried. Any caller may, signed in
    or not: the token is the authorization, and a bearer token, if one is sent, is ignored, so
    a person who opens the link while signed in, even to another account, unsubscribes the
    same way. The link in the mail opens a page of the web, which calls this operation with the
    token from that link; the token goes in the body, so that it stays out of the URLs the API
    logs. Mail scanners open links on their own, so the page asks before calling it.

    When no subscription has the token, because it was already deleted, the link is wrong, or
    the token was signed with a secret that has since changed, the API answers 404 with the
    code `subscription_not_found`.
    """)
  @summary("Unsubscribe through a mail's link.")
  @route("/subscriptions/unsubscribe")
  @post
  @useAuth(NoAuth | BearerAuth)
  op unsubscribe(@body body: Unsubscription):
    | {
        @statusCode _: 204;
      }
    | BadRequestError
    | NotFoundError;

  @doc("""
    Lists the notifications sent to the caller, most recently sent first. A cursor is only
    valid with the filters of the request that returned it.
    """)
  @summary("List my notifications.")
  @route("/accounts/me/notifications")
  @get
  @extension("x-minimum-role", "user")
  op listMyNotifications(
    @doc("How many notifications to return. Defaults to 50.")
    @query
    @minValue(1)
    @maxValue(200)
    limit?: int32,

    @doc("The `nextCursor` of the previous page.")
    @query
    cursor?: string,

    @doc("Only notifications about this phenomenon.")
    @query
    phenomenonId?: PhenomenonId,
  ): NotificationPage | BadRequestError | UnauthorizedError | ForbiddenError;
}

@route("/accounts")
namespace Accounts {
  @doc("""
    Returns the caller's own account, creating it with the role `user` on the first call.
    Clients use it to learn which role the signed-in person holds.
    """)
  @summary("The caller's account.")
  @route("/me")
  @get
  @extension("x-minimum-role", "user")
  op getMyAccount(): Account | UnauthorizedError;

  @doc("""
    Changes the caller's own first and last name. The change is written to the identity
    provider first and then to the account, so it shows at once and is still there after
    signing out and in. Nothing changes when the request fails.
    
    The email does not change here. The person changes it through the identity provider,
    which sends a link to the new address; the account shows the new email once that link
    is followed and a token carries it. Until then the previous email stays. A body whose
    `email` is not the account's current one answers 400 `email_change_needs_confirmation`.
    
    A value outside the limits of the request body answers 400 `invalid_request`, as
    everywhere else. A value inside them that the identity provider refuses answers 400
    `invalid_account_details`; an identity provider that could not be reached, or that
    failed in another way, answers 503 `account_update_unavailable`. It no longer answers
    409, since the email does not change; the response stays listed for older clients.
    """)
  @summary("Edit the caller's own details.")
  @route("/me/profile")
  @put
  @extension("x-minimum-role", "user")
  op updateMyProfile(@body body: MyProfile):
    | Account
    | BadRequestError
    | UnauthorizedError
    | ConflictError
    | ServiceUnavailableError;

  @doc("""
    Changes the language of the caller's own account. It decides the language of the mail the
    API sends to the account, and the web interface applies it when the person is signed in.
    The change is written to the identity provider first, so that its own pages and mail match,
    and then to the account. Nothing changes when the request fails.
    
    No operation changes the language of another account, admins included.
    
    A value that is not one of the languages answers 400 `invalid_request`, as everywhere
    else. An identity provider that could not be reached, or that failed, answers 503
    `account_update_unavailable`.
    """)
  @summary("Choose the caller's own language.")
  @route("/me/locale")
  @put
  @extension("x-minimum-role", "user")
  op updateMyLocale(@body body: AccountLocale):
    | Account
    | BadRequestError
    | UnauthorizedError
    | ServiceUnavailableError;

  @doc("""
    Lists accounts and their roles, oldest first. Every filter is optional, and the ones
    given combine: an account is listed only when it matches all of them.
    
    A cursor is only valid with the filters of the request that returned it; pass the same
    filters again with it. When both dates are given, `createdFrom` must be earlier than
    `createdBefore`, or the API answers 400 with the code `invalid_date_range`.
    """)
  @summary("List accounts.")
  @get
  @extension("x-minimum-role", "admin")
  op listAccounts(
    @doc("How many accounts to return. Defaults to 50.")
    @query
    @minValue(1)
    @maxValue(200)
    limit?: int32,

    @doc("The `nextCursor` of the previous page.")
    @query
    cursor?: string,

    @doc("Only accounts with this role.")
    @query
    role?: Role,

    @doc("""
      Only accounts whose username, name or email contains this text, ignoring case.
      Every character is taken literally.
      """)
    @query
    @minLength(1)
    @maxLength(100)
    q?: string,

    @doc("Only accounts created at or after this instant.")
    @query
    createdFrom?: utcDateTime,

    @doc("Only accounts created before this instant. Together with `createdFrom`, a half-open range.")
    @query
    createdBefore?: utcDateTime,
  ): AccountPage | BadRequestError | UnauthorizedError | ForbiddenError;

  @doc("""
    Changes an account's role. Admins cannot change their own role, which answers 403 with
    the code `own_role_change_forbidden`; this keeps the system from losing its last admin.
    """)
  @summary("Change an account's role.")
  @route("/{accountId}/role")
  @put
  @extension("x-minimum-role", "admin")
  op changeAccountRole(
    @path
    @format("uuid")
    accountId: string,

    @body body: {
      role: Role;
    },
  ):
    | Account
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError;

  @doc("""
    Changes another account's first name, last name and email. Only admins may; the person's
    own details are edited with `updateMyProfile`. It writes and fails the way
    `updateMyProfile` does: 400 `invalid_account_details`, 409 `email_already_in_use` and
    503 `account_update_unavailable`, and nothing changes in any of them. The person sees the
    new details the next time they sign in.
    
    An admin's change of email is trusted: the new address counts as verified, so the person
    signs in with it without following any link. They are told of the change by mail, at
    the new address and at the previous one. An admin's own email is not changed here: on
    their own account, a body whose `email` is not the current one answers 400
    `email_change_needs_confirmation`, as `updateMyProfile` does.
    """)
  @summary("Edit an account's details.")
  @route("/{accountId}/profile")
  @put
  @extension("x-minimum-role", "admin")
  op updateAccountProfile(
    @path
    @format("uuid")
    accountId: string,

    @body body: AccountProfile,
  ):
    | Account
    | BadRequestError
    | UnauthorizedError
    | ForbiddenError
    | NotFoundError
    | ConflictError
    | ServiceUnavailableError;
}
