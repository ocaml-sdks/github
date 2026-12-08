(** The enum [EnvironmentOrderField].

Properties by which environments connections can be ordered

{ul
 {- [`NAME]: Order environments by name.}} *)

type t = Types.environment_order_field

let to_string : t -> string = function `NAME -> "NAME" | `Unknown s -> s
let of_string : string -> t = function "NAME" -> `NAME | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnvironmentOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
