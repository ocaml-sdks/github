(** The scalar [X509Certificate].

A valid x509 certificate string *)

type t = Types.x509_certificate = X509_certificate of string [@@unboxed]

let of_string s = X509_certificate s
let to_string (X509_certificate s) = s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"X509Certificate" ~dec:of_string ~enc:to_string
         Jsont.string))
