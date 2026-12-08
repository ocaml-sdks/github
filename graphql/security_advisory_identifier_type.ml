(** The enum [SecurityAdvisoryIdentifierType].

Identifier formats available for advisories.

{ul
 {- [`CVE]: Common Vulnerabilities and Exposures Identifier.}
 {- [`GHSA]: GitHub Security Advisory ID.}} *)

type t = Types.security_advisory_identifier_type

let to_string : t -> string = function
  | `CVE -> "CVE"
  | `GHSA -> "GHSA"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CVE" -> `CVE
  | "GHSA" -> `GHSA
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SecurityAdvisoryIdentifierType" ~dec:of_string
         ~enc:to_string Jsont.string))
