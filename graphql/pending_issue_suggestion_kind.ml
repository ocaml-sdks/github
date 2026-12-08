(** The enum [PendingIssueSuggestionKind].

The kind of pending issue suggestion being applied.

{ul
 {- [`TYPE]: Set the issue's type to the suggested issue type.}
 {- [`LABEL]: Add the suggested label to the issue.}
 {- [`FIELD]: Set the suggested issue field value on the issue.}
 {- [`ASSIGNEE]: Add the suggested assignee to the issue.}
 {- [`CLOSE]: Close the issue with the suggested state reason (and duplicate target, when applicable).}} *)

type t = Types.pending_issue_suggestion_kind

let to_string : t -> string = function
  | `TYPE -> "TYPE"
  | `LABEL -> "LABEL"
  | `FIELD -> "FIELD"
  | `ASSIGNEE -> "ASSIGNEE"
  | `CLOSE -> "CLOSE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TYPE" -> `TYPE
  | "LABEL" -> `LABEL
  | "FIELD" -> `FIELD
  | "ASSIGNEE" -> `ASSIGNEE
  | "CLOSE" -> `CLOSE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PendingIssueSuggestionKind" ~dec:of_string
         ~enc:to_string Jsont.string))
