(** The enum [EnterpriseTeamMemberOrderField].

Properties by which enterprise team member connections can be ordered.

{ul
 {- [`ID]: Order enterprise team members by ID.}
 {- [`LOGIN]: Order enterprise team members by login.}
 {- [`CREATED_AT]: Order enterprise team members by creation time.}} *)

type t = Types.enterprise_team_member_order_field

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
      (Jsont.map ~kind:"EnterpriseTeamMemberOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
