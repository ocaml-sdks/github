(** The enum [OrganizationInvitationSource].

The possible organization invitation sources.

{ul
 {- [`UNKNOWN]: The invitation was sent before this feature was added}
 {- [`MEMBER]: The invitation was created from the web interface or from API}
 {- [`SCIM]: The invitation was created from SCIM}
 {- [`ENTERPRISE_ORGANIZATION_CREATION]: The invitation was created with an enterprise organization}} *)

type t = Types.organization_invitation_source

let to_string : t -> string = function
  | `UNKNOWN -> "UNKNOWN"
  | `MEMBER -> "MEMBER"
  | `SCIM -> "SCIM"
  | `ENTERPRISE_ORGANIZATION_CREATION -> "ENTERPRISE_ORGANIZATION_CREATION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UNKNOWN" -> `UNKNOWN
  | "MEMBER" -> `MEMBER
  | "SCIM" -> `SCIM
  | "ENTERPRISE_ORGANIZATION_CREATION" -> `ENTERPRISE_ORGANIZATION_CREATION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationInvitationSource" ~dec:of_string
         ~enc:to_string Jsont.string))
