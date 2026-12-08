(** The enum [ReportedContentClassifiers].

The reasons a piece of content can be reported or minimized.

{ul
 {- [`SPAM]: A spammy piece of content}
 {- [`ABUSE]: An abusive or harassing piece of content}
 {- [`OFF_TOPIC]: An irrelevant piece of content}
 {- [`OUTDATED]: An outdated piece of content}
 {- [`DUPLICATE]: A duplicated piece of content}
 {- [`RESOLVED]: The content has been resolved}
 {- [`LOW_QUALITY]: A low quality piece of content}} *)

type t = Types.reported_content_classifiers

let to_string : t -> string = function
  | `SPAM -> "SPAM"
  | `ABUSE -> "ABUSE"
  | `OFF_TOPIC -> "OFF_TOPIC"
  | `OUTDATED -> "OUTDATED"
  | `DUPLICATE -> "DUPLICATE"
  | `RESOLVED -> "RESOLVED"
  | `LOW_QUALITY -> "LOW_QUALITY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SPAM" -> `SPAM
  | "ABUSE" -> `ABUSE
  | "OFF_TOPIC" -> `OFF_TOPIC
  | "OUTDATED" -> `OUTDATED
  | "DUPLICATE" -> `DUPLICATE
  | "RESOLVED" -> `RESOLVED
  | "LOW_QUALITY" -> `LOW_QUALITY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ReportedContentClassifiers" ~dec:of_string
         ~enc:to_string Jsont.string))
