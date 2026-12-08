(** The enum [PinnedEnvironmentOrderField].

Properties by which pinned environments connections can be ordered

{ul
 {- [`POSITION]: Order pinned environments by position}} *)

type t = Types.pinned_environment_order_field

let to_string : t -> string = function
  | `POSITION -> "POSITION"
  | `Unknown s -> s

let of_string : string -> t = function
  | "POSITION" -> `POSITION
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PinnedEnvironmentOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
