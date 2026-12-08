(** The enum [SamlDigestAlgorithm].

The possible digest algorithms used to sign SAML requests for an identity provider.

{ul
 {- [`SHA1]: SHA1}
 {- [`SHA256]: SHA256}
 {- [`SHA384]: SHA384}
 {- [`SHA512]: SHA512}} *)

type t = Types.saml_digest_algorithm

let to_string : t -> string = function
  | `SHA1 -> "SHA1"
  | `SHA256 -> "SHA256"
  | `SHA384 -> "SHA384"
  | `SHA512 -> "SHA512"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SHA1" -> `SHA1
  | "SHA256" -> `SHA256
  | "SHA384" -> `SHA384
  | "SHA512" -> `SHA512
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SamlDigestAlgorithm" ~dec:of_string ~enc:to_string
         Jsont.string))
