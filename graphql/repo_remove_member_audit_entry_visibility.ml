(** The enum [RepoRemoveMemberAuditEntryVisibility].

The privacy of a repository

{ul
 {- [`INTERNAL]: The repository is visible only to users in the same enterprise.}
 {- [`PRIVATE]: The repository is visible only to those with explicit access.}
 {- [`PUBLIC]: The repository is visible to everyone.}} *)

type t = Types.repo_remove_member_audit_entry_visibility

let to_string : t -> string = function
  | `INTERNAL -> "INTERNAL"
  | `PRIVATE -> "PRIVATE"
  | `PUBLIC -> "PUBLIC"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INTERNAL" -> `INTERNAL
  | "PRIVATE" -> `PRIVATE
  | "PUBLIC" -> `PUBLIC
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepoRemoveMemberAuditEntryVisibility" ~dec:of_string
         ~enc:to_string Jsont.string))
