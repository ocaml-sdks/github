(** The enum [SecurityAdvisoryClassification].

Classification of the advisory.

{ul
 {- [`GENERAL]: Classification of general advisories.}
 {- [`MALWARE]: Classification of malware advisories.}} *)

type t = Types.security_advisory_classification

let to_string : t -> string = function
  | `GENERAL -> "GENERAL"
  | `MALWARE -> "MALWARE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "GENERAL" -> `GENERAL
  | "MALWARE" -> `MALWARE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SecurityAdvisoryClassification" ~dec:of_string
         ~enc:to_string Jsont.string))
