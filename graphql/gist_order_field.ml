(** The enum [GistOrderField].

Properties by which gist connections can be ordered.

{ul
 {- [`CREATED_AT]: Order gists by creation time}
 {- [`UPDATED_AT]: Order gists by update time}
 {- [`PUSHED_AT]: Order gists by push time}} *)

type t = Types.gist_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `UPDATED_AT -> "UPDATED_AT"
  | `PUSHED_AT -> "PUSHED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | "UPDATED_AT" -> `UPDATED_AT
  | "PUSHED_AT" -> `PUSHED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GistOrderField" ~dec:of_string ~enc:to_string
         Jsont.string))
