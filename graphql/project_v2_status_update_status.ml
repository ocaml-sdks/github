(** The enum [ProjectV2StatusUpdateStatus].

The possible statuses of a project v2.

{ul
 {- [`INACTIVE]: A project v2 that is inactive.}
 {- [`ON_TRACK]: A project v2 that is on track with no risks.}
 {- [`AT_RISK]: A project v2 that is at risk and encountering some challenges.}
 {- [`OFF_TRACK]: A project v2 that is off track and needs attention.}
 {- [`COMPLETE]: A project v2 that is complete.}} *)

type t = Types.project_v2_status_update_status

let to_string : t -> string = function
  | `INACTIVE -> "INACTIVE"
  | `ON_TRACK -> "ON_TRACK"
  | `AT_RISK -> "AT_RISK"
  | `OFF_TRACK -> "OFF_TRACK"
  | `COMPLETE -> "COMPLETE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INACTIVE" -> `INACTIVE
  | "ON_TRACK" -> `ON_TRACK
  | "AT_RISK" -> `AT_RISK
  | "OFF_TRACK" -> `OFF_TRACK
  | "COMPLETE" -> `COMPLETE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2StatusUpdateStatus" ~dec:of_string
         ~enc:to_string Jsont.string))
