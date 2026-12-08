(** The enum [SecurityAdvisorySeverity].

Severity of the vulnerability.

{ul
 {- [`LOW]: Low.}
 {- [`MODERATE]: Moderate.}
 {- [`HIGH]: High.}
 {- [`CRITICAL]: Critical.}
 {- [`UNKNOWN]: Unknown.}} *)

type t = Types.security_advisory_severity

let to_string : t -> string = function
  | `LOW -> "LOW"
  | `MODERATE -> "MODERATE"
  | `HIGH -> "HIGH"
  | `CRITICAL -> "CRITICAL"
  | `UNKNOWN -> "UNKNOWN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOW" -> `LOW
  | "MODERATE" -> `MODERATE
  | "HIGH" -> `HIGH
  | "CRITICAL" -> `CRITICAL
  | "UNKNOWN" -> `UNKNOWN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SecurityAdvisorySeverity" ~dec:of_string ~enc:to_string
         Jsont.string))
