(** The enum [OrganizationMigrationState].

The Octoshift Organization migration state.

{ul
 {- [`NOT_STARTED]: The Octoshift migration has not started.}
 {- [`QUEUED]: The Octoshift migration has been queued.}
 {- [`IN_PROGRESS]: The Octoshift migration is in progress.}
 {- [`PRE_REPO_MIGRATION]: The Octoshift migration is performing pre repository migrations.}
 {- [`REPO_MIGRATION]: The Octoshift org migration is performing repository migrations.}
 {- [`POST_REPO_MIGRATION]: The Octoshift migration is performing post repository migrations.}
 {- [`SUCCEEDED]: The Octoshift migration has succeeded.}
 {- [`FAILED]: The Octoshift migration has failed.}
 {- [`PENDING_VALIDATION]: The Octoshift migration needs to have its credentials validated.}
 {- [`FAILED_VALIDATION]: The Octoshift migration has invalid credentials.}} *)

type t = Types.organization_migration_state

let to_string : t -> string = function
  | `NOT_STARTED -> "NOT_STARTED"
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `PRE_REPO_MIGRATION -> "PRE_REPO_MIGRATION"
  | `REPO_MIGRATION -> "REPO_MIGRATION"
  | `POST_REPO_MIGRATION -> "POST_REPO_MIGRATION"
  | `SUCCEEDED -> "SUCCEEDED"
  | `FAILED -> "FAILED"
  | `PENDING_VALIDATION -> "PENDING_VALIDATION"
  | `FAILED_VALIDATION -> "FAILED_VALIDATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOT_STARTED" -> `NOT_STARTED
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "PRE_REPO_MIGRATION" -> `PRE_REPO_MIGRATION
  | "REPO_MIGRATION" -> `REPO_MIGRATION
  | "POST_REPO_MIGRATION" -> `POST_REPO_MIGRATION
  | "SUCCEEDED" -> `SUCCEEDED
  | "FAILED" -> `FAILED
  | "PENDING_VALIDATION" -> `PENDING_VALIDATION
  | "FAILED_VALIDATION" -> `FAILED_VALIDATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationMigrationState" ~dec:of_string
         ~enc:to_string Jsont.string))
