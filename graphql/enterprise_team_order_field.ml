(** The enum [EnterpriseTeamOrderField].

Properties by which enterprise team connections can be ordered.

{ul
 {- [`ID]: Order enterprise teams by ID.}
 {- [`NAME]: Order enterprise teams by name.}
 {- [`CREATED_AT]: Order enterprise teams by creation time.}} *)

type t = Types.enterprise_team_order_field

let to_string : t -> string = function
  | `ID -> "ID"
  | `NAME -> "NAME"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ID" -> `ID
  | "NAME" -> `NAME
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseTeamOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
