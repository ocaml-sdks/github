(** The enum [EnterpriseAdministratorRole].

The possible administrator roles in an enterprise account.

{ul
 {- [`OWNER]: Represents an owner of the enterprise account.}
 {- [`BILLING_MANAGER]: Represents a billing manager of the enterprise account.}
 {- [`UNAFFILIATED]: Unaffiliated member of the enterprise account without an admin role.}} *)

type t = Types.enterprise_administrator_role

let to_string : t -> string = function
  | `OWNER -> "OWNER"
  | `BILLING_MANAGER -> "BILLING_MANAGER"
  | `UNAFFILIATED -> "UNAFFILIATED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "OWNER" -> `OWNER
  | "BILLING_MANAGER" -> `BILLING_MANAGER
  | "UNAFFILIATED" -> `UNAFFILIATED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseAdministratorRole" ~dec:of_string
         ~enc:to_string Jsont.string))
