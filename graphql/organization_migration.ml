(** The object type [OrganizationMigration].

A GitHub Enterprise Importer (GEI) organization migration. *)

open Graphql_select

type t = Types.organization_migration

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (string option, t) Selection.t =
  Field.scalar "databaseId" "String" Field.named Jsont.string

(** The reason the organization migration failed. *)
let failure_reason : (string option, t) Selection.t =
  Field.scalar "failureReason" "String" Field.named Jsont.string

(** The Node ID of the OrganizationMigration object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The remaining amount of repos to be migrated. *)
let remaining_repositories_count : (int option, t) Selection.t =
  Field.scalar "remainingRepositoriesCount" "Int" Field.named Scalar.small_int

(** The name of the source organization to be migrated. *)
let source_org_name : (string, t) Selection.t =
  Field.scalar "sourceOrgName" "String" Field.(non_null named) Jsont.string

(** The URL of the source organization to migrate. *)
let source_org_url : (Types.uri, t) Selection.t =
  Field.scalar "sourceOrgUrl" "URI" Field.(non_null named) Uri.jsont

(** The migration state. *)
let state : (Types.organization_migration_state, t) Selection.t =
  Field.scalar "state" "OrganizationMigrationState"
    Field.(non_null named)
    Organization_migration_state.jsont

(** The name of the target organization. *)
let target_org_name : (string, t) Selection.t =
  Field.scalar "targetOrgName" "String" Field.(non_null named) Jsont.string

(** The total amount of repositories to be migrated. *)
let total_repositories_count : (int option, t) Selection.t =
  Field.scalar "totalRepositoriesCount" "Int" Field.named Scalar.small_int

(** [lookup sel ids] is [sel] on the objects of type [OrganizationMigration] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"OrganizationMigration" sel ids
