(** The scalar [GitObjectID].

A Git object ID. *)

type t = Types.git_object_id = Git_object_id of string [@@unboxed]

let of_string s = Git_object_id s
let to_string (Git_object_id s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GitObjectID" ~dec:of_string ~enc:to_string Jsont.string))
