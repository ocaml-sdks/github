(** The enum [OauthApplicationCreateAuditEntryState].

The state of an OAuth application when it was created.

{ul
 {- [`ACTIVE]: The OAuth application was active and allowed to have OAuth Accesses.}
 {- [`SUSPENDED]: The OAuth application was suspended from generating OAuth Accesses due to abuse or security concerns.}
 {- [`PENDING_DELETION]: The OAuth application was in the process of being deleted.}} *)

type t = Types.oauth_application_create_audit_entry_state

let to_string : t -> string = function
  | `ACTIVE -> "ACTIVE"
  | `SUSPENDED -> "SUSPENDED"
  | `PENDING_DELETION -> "PENDING_DELETION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACTIVE" -> `ACTIVE
  | "SUSPENDED" -> `SUSPENDED
  | "PENDING_DELETION" -> `PENDING_DELETION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OauthApplicationCreateAuditEntryState" ~dec:of_string
         ~enc:to_string Jsont.string))
