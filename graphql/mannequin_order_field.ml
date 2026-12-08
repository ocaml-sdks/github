(** The enum [MannequinOrderField].

Properties by which mannequins can be ordered.

{ul
 {- [`LOGIN]: Order mannequins alphabetically by their source login.}
 {- [`CREATED_AT]: Order mannequins why when they were created.}} *)

type t = Types.mannequin_order_field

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
      (Jsont.map ~kind:"MannequinOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
