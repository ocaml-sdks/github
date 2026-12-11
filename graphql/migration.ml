(** The interface [Migration].

Represents a GitHub Enterprise Importer (GEI) migration. *)

open Graphql_select

type t = Types.migration

(** The migration flag to continue on error. *)
let continue_on_error : (bool, t) Selection.t =
  Field.scalar "continueOnError" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (string option, t) Selection.t =
  Field.scalar "databaseId" "String" Field.named Jsont.string

(** The reason the migration failed. *)
let failure_reason : (string option, t) Selection.t =
  Field.scalar "failureReason" "String" Field.named Jsont.string

(** The Node ID of the Migration object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The URL for the migration log (expires 1 day after migration completes). *)
let migration_log_url : (Types.uri option, t) Selection.t =
  Field.scalar "migrationLogUrl" "URI" Field.named Uri.jsont

(** The migration source. *)
let migration_source (sel : ('a, Types.migration_source) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "migrationSource" "MigrationSource" Field.(non_null named) sel

(** The target repository name. *)
let repository_name : (string, t) Selection.t =
  Field.scalar "repositoryName" "String" Field.(non_null named) Jsont.string

(** The migration source URL, for example [https://github.com] or [https://monalisa.ghe.com]. *)
let source_url : (Types.uri, t) Selection.t =
  Field.scalar "sourceUrl" "URI" Field.(non_null named) Uri.jsont

(** The migration state. *)
let state : (Types.migration_state, t) Selection.t =
  Field.scalar "state" "MigrationState"
    Field.(non_null named)
    Migration_state.jsont

(** The number of warnings encountered for this migration. To review the warnings, check the {{:https://docs.github.com/migrations/using-github-enterprise-importer/completing-your-migration-with-github-enterprise-importer/accessing-your-migration-logs-for-github-enterprise-importer} Migration Log}. *)
let warnings_count : (int, t) Selection.t =
  Field.scalar "warningsCount" "Int" Field.(non_null named) Scalar.small_int

(** [on_repository_migration sel] is [sel] on the objects of type [RepositoryMigration], and [None] on the others. *)
let on_repository_migration (sel : ('a, Types.repository_migration) Selection.t)
    : ('a option, t) Selection.t =
  Field.on "RepositoryMigration" [ "RepositoryMigration" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "RepositoryMigration" ] sel
