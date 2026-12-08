(** The enum [MigrationState].

The GitHub Enterprise Importer (GEI) migration state.

{ul
 {- [`NOT_STARTED]: The migration has not started.}
 {- [`QUEUED]: The migration has been queued.}
 {- [`IN_PROGRESS]: The migration is in progress.}
 {- [`SUCCEEDED]: The migration has succeeded.}
 {- [`FAILED]: The migration has failed.}
 {- [`PENDING_VALIDATION]: The migration needs to have its credentials validated.}
 {- [`FAILED_VALIDATION]: The migration has invalid credentials.}} *)

type t = Types.migration_state

let to_string : t -> string = function
  | `NOT_STARTED -> "NOT_STARTED"
  | `QUEUED -> "QUEUED"
  | `IN_PROGRESS -> "IN_PROGRESS"
  | `SUCCEEDED -> "SUCCEEDED"
  | `FAILED -> "FAILED"
  | `PENDING_VALIDATION -> "PENDING_VALIDATION"
  | `FAILED_VALIDATION -> "FAILED_VALIDATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOT_STARTED" -> `NOT_STARTED
  | "QUEUED" -> `QUEUED
  | "IN_PROGRESS" -> `IN_PROGRESS
  | "SUCCEEDED" -> `SUCCEEDED
  | "FAILED" -> `FAILED
  | "PENDING_VALIDATION" -> `PENDING_VALIDATION
  | "FAILED_VALIDATION" -> `FAILED_VALIDATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MigrationState" ~dec:of_string ~enc:to_string
         Jsont.string))
