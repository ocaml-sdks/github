(** The enum [SamlSignatureAlgorithm].

The possible signature algorithms used to sign SAML requests for a Identity Provider.

{ul
 {- [`RSA_SHA1]: RSA-SHA1}
 {- [`RSA_SHA256]: RSA-SHA256}
 {- [`RSA_SHA384]: RSA-SHA384}
 {- [`RSA_SHA512]: RSA-SHA512}} *)

type t = Types.saml_signature_algorithm

let to_string : t -> string = function
  | `RSA_SHA1 -> "RSA_SHA1"
  | `RSA_SHA256 -> "RSA_SHA256"
  | `RSA_SHA384 -> "RSA_SHA384"
  | `RSA_SHA512 -> "RSA_SHA512"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RSA_SHA1" -> `RSA_SHA1
  | "RSA_SHA256" -> `RSA_SHA256
  | "RSA_SHA384" -> `RSA_SHA384
  | "RSA_SHA512" -> `RSA_SHA512
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SamlSignatureAlgorithm" ~dec:of_string ~enc:to_string
         Jsont.string))
