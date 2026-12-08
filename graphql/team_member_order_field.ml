(** The enum [TeamMemberOrderField].

Properties by which team member connections can be ordered.

{ul
 {- [`LOGIN]: Order team members by login}
 {- [`CREATED_AT]: Order team members by creation time}} *)

type t = Types.team_member_order_field

let to_string : t -> string = function
  | `LOGIN -> "LOGIN"
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOGIN" -> `LOGIN
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TeamMemberOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
