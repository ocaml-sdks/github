(** The enum [ProjectV2ItemType].

The type of a project item.

{ul
 {- [`ISSUE]: Issue}
 {- [`PULL_REQUEST]: Pull Request}
 {- [`DRAFT_ISSUE]: Draft Issue}
 {- [`REDACTED]: Redacted Item}} *)

type t = Types.project_v2_item_type

let to_string : t -> string = function
  | `ISSUE -> "ISSUE"
  | `PULL_REQUEST -> "PULL_REQUEST"
  | `DRAFT_ISSUE -> "DRAFT_ISSUE"
  | `REDACTED -> "REDACTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ISSUE" -> `ISSUE
  | "PULL_REQUEST" -> `PULL_REQUEST
  | "DRAFT_ISSUE" -> `DRAFT_ISSUE
  | "REDACTED" -> `REDACTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2ItemType" ~dec:of_string ~enc:to_string
         Jsont.string))
