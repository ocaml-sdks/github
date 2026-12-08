(** The scalar [GitRefname].

A fully qualified reference name (e.g. [refs/heads/master]). *)

type t = Types.git_refname = Git_refname of string [@@unboxed]

let of_string s = Git_refname s
let to_string (Git_refname s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GitRefname" ~dec:of_string ~enc:to_string Jsont.string))
