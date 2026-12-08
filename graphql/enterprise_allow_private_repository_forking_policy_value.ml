(** The enum [EnterpriseAllowPrivateRepositoryForkingPolicyValue].

The possible values for the enterprise allow private repository forking policy value.

{ul
 {- [`ENTERPRISE_ORGANIZATIONS]: Members can fork a repository to an organization within this enterprise.}
 {- [`SAME_ORGANIZATION]: Members can fork a repository only within the same organization (intra-org).}
 {- [`SAME_ORGANIZATION_USER_ACCOUNTS]: Members can fork a repository to their user account or within the same organization.}
 {- [`ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS]: Members can fork a repository to their enterprise-managed user account or an organization inside this enterprise.}
 {- [`USER_ACCOUNTS]: Members can fork a repository to their user account.}
 {- [`EVERYWHERE]: Members can fork a repository to their user account or an organization, either inside or outside of this enterprise. Internal repositories can only be forked inside of this enterprise.}} *)

type t = Types.enterprise_allow_private_repository_forking_policy_value

let to_string : t -> string = function
  | `ENTERPRISE_ORGANIZATIONS -> "ENTERPRISE_ORGANIZATIONS"
  | `SAME_ORGANIZATION -> "SAME_ORGANIZATION"
  | `SAME_ORGANIZATION_USER_ACCOUNTS -> "SAME_ORGANIZATION_USER_ACCOUNTS"
  | `ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS ->
      "ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS"
  | `USER_ACCOUNTS -> "USER_ACCOUNTS"
  | `EVERYWHERE -> "EVERYWHERE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENTERPRISE_ORGANIZATIONS" -> `ENTERPRISE_ORGANIZATIONS
  | "SAME_ORGANIZATION" -> `SAME_ORGANIZATION
  | "SAME_ORGANIZATION_USER_ACCOUNTS" -> `SAME_ORGANIZATION_USER_ACCOUNTS
  | "ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS" ->
      `ENTERPRISE_ORGANIZATIONS_USER_ACCOUNTS
  | "USER_ACCOUNTS" -> `USER_ACCOUNTS
  | "EVERYWHERE" -> `EVERYWHERE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseAllowPrivateRepositoryForkingPolicyValue"
         ~dec:of_string ~enc:to_string Jsont.string))
