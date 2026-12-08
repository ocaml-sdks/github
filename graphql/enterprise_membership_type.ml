(** The enum [EnterpriseMembershipType].

The possible values we have for filtering Platform::Objects::User#enterprises.

{ul
 {- [`ALL]: Returns all enterprises in which the user is a member, admin, or billing manager.}
 {- [`ADMIN]: Returns all enterprises in which the user is an admin.}
 {- [`BILLING_MANAGER]: Returns all enterprises in which the user is a billing manager.}
 {- [`ORG_MEMBERSHIP]: Returns all enterprises in which the user is a member of an org that is owned by the enterprise.}} *)

type t = Types.enterprise_membership_type

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `ADMIN -> "ADMIN"
  | `BILLING_MANAGER -> "BILLING_MANAGER"
  | `ORG_MEMBERSHIP -> "ORG_MEMBERSHIP"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "ADMIN" -> `ADMIN
  | "BILLING_MANAGER" -> `BILLING_MANAGER
  | "ORG_MEMBERSHIP" -> `ORG_MEMBERSHIP
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseMembershipType" ~dec:of_string ~enc:to_string
         Jsont.string))
