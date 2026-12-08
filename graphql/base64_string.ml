(** The scalar [Base64String].

A (potentially binary) string encoded using base64. *)

type t = Types.base64_string = Base64_string of string [@@unboxed]

let of_string s = Base64_string s
let to_string (Base64_string s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"Base64String" ~dec:of_string ~enc:to_string Jsont.string))
