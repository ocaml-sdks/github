(** The enum [EnterpriseUserAccountMembershipRole].

The possible roles for enterprise membership.

{ul
 {- [`MEMBER]: The user is a member of an organization in the enterprise.}
 {- [`OWNER]: The user is an owner of an organization in the enterprise.}
 {- [`UNAFFILIATED]: The user is not an owner of the enterprise, and not a member or owner of any organizations in the enterprise; only for EMU-enabled enterprises.}} *)

type t = Types.enterprise_user_account_membership_role

let to_string : t -> string = function
  | `MEMBER -> "MEMBER"
  | `OWNER -> "OWNER"
  | `UNAFFILIATED -> "UNAFFILIATED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MEMBER" -> `MEMBER
  | "OWNER" -> `OWNER
  | "UNAFFILIATED" -> `UNAFFILIATED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseUserAccountMembershipRole" ~dec:of_string
         ~enc:to_string Jsont.string))
