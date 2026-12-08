(** The scalar [GitSSHRemote].

Git SSH string *)

type t = Types.git_ssh_remote = Git_ssh_remote of string [@@unboxed]

let of_string s = Git_ssh_remote s
let to_string (Git_ssh_remote s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GitSSHRemote" ~dec:of_string ~enc:to_string Jsont.string))
