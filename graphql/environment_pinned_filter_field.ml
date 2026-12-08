(** The enum [EnvironmentPinnedFilterField].

Properties by which environments connections can be ordered

{ul
 {- [`ALL]: All environments will be returned.}
 {- [`ONLY]: Only pinned environment will be returned}
 {- [`NONE]: Environments exclude pinned will be returned}} *)

type t = Types.environment_pinned_filter_field

let to_string : t -> string = function
  | `ALL -> "ALL"
  | `ONLY -> "ONLY"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALL" -> `ALL
  | "ONLY" -> `ONLY
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnvironmentPinnedFilterField" ~dec:of_string
         ~enc:to_string Jsont.string))
