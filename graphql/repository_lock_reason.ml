(** The enum [RepositoryLockReason].

The possible reasons a given repository could be in a locked state.

{ul
 {- [`MOVING]: The repository is locked due to a move.}
 {- [`BILLING]: The repository is locked due to a billing related reason.}
 {- [`RENAME]: The repository is locked due to a rename.}
 {- [`MIGRATING]: The repository is locked due to a migration.}
 {- [`TRADE_RESTRICTION]: The repository is locked due to a trade controls related reason.}
 {- [`TRANSFERRING_OWNERSHIP]: The repository is locked due to an ownership transfer.}} *)

type t = Types.repository_lock_reason

let to_string : t -> string = function
  | `MOVING -> "MOVING"
  | `BILLING -> "BILLING"
  | `RENAME -> "RENAME"
  | `MIGRATING -> "MIGRATING"
  | `TRADE_RESTRICTION -> "TRADE_RESTRICTION"
  | `TRANSFERRING_OWNERSHIP -> "TRANSFERRING_OWNERSHIP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MOVING" -> `MOVING
  | "BILLING" -> `BILLING
  | "RENAME" -> `RENAME
  | "MIGRATING" -> `MIGRATING
  | "TRADE_RESTRICTION" -> `TRADE_RESTRICTION
  | "TRANSFERRING_OWNERSHIP" -> `TRANSFERRING_OWNERSHIP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryLockReason" ~dec:of_string ~enc:to_string
         Jsont.string))
