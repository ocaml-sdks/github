(** The enum [PackageOrderField].

Properties by which package connections can be ordered.

{ul
 {- [`CREATED_AT]: Order packages by creation time}} *)

type t = Types.package_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PackageOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
