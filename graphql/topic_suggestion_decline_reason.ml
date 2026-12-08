(** The enum [TopicSuggestionDeclineReason].

Reason that the suggested topic is declined.

{ul
 {- [`NOT_RELEVANT]: The suggested topic is not relevant to the repository.}
 {- [`TOO_SPECIFIC]: The suggested topic is too specific for the repository (e.g. #ruby-on-rails-version-4-2-1).}
 {- [`PERSONAL_PREFERENCE]: The viewer does not like the suggested topic.}
 {- [`TOO_GENERAL]: The suggested topic is too general for the repository.}} *)

type t = Types.topic_suggestion_decline_reason

let to_string : t -> string = function
  | `NOT_RELEVANT -> "NOT_RELEVANT"
  | `TOO_SPECIFIC -> "TOO_SPECIFIC"
  | `PERSONAL_PREFERENCE -> "PERSONAL_PREFERENCE"
  | `TOO_GENERAL -> "TOO_GENERAL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NOT_RELEVANT" -> `NOT_RELEVANT
  | "TOO_SPECIFIC" -> `TOO_SPECIFIC
  | "PERSONAL_PREFERENCE" -> `PERSONAL_PREFERENCE
  | "TOO_GENERAL" -> `TOO_GENERAL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TopicSuggestionDeclineReason" ~dec:of_string
         ~enc:to_string Jsont.string))
