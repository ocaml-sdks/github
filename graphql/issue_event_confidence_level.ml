(** The enum [IssueEventConfidenceLevel].

The confidence level associated with an agent's issue event action.

{ul
 {- [`LOW]: Low confidence.}
 {- [`MEDIUM]: Medium confidence.}
 {- [`HIGH]: High confidence.}} *)

type t = Types.issue_event_confidence_level

let to_string : t -> string = function
  | `LOW -> "LOW"
  | `MEDIUM -> "MEDIUM"
  | `HIGH -> "HIGH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LOW" -> `LOW
  | "MEDIUM" -> `MEDIUM
  | "HIGH" -> `HIGH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueEventConfidenceLevel" ~dec:of_string ~enc:to_string
         Jsont.string))
