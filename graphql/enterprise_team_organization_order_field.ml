(** The enum [EnterpriseTeamOrganizationOrderField].

Properties by which enterprise team organization connections can be ordered.

{ul
 {- [`ID]: Order enterprise team organizations by ID.}
 {- [`LOGIN]: Order enterprise team organizations by login.}
 {- [`CREATED_AT]: Order enterprise team organizations by creation time.}} *)

type t = Types.enterprise_team_organization_order_field

let to_string : t -> string = function
  | `ID -> "ID"
  | `LOGIN -> "LOGIN"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ID" -> `ID
  | "LOGIN" -> `LOGIN
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseTeamOrganizationOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
