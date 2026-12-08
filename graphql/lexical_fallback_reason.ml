(** The enum [LexicalFallbackReason].

Reason why a semantic or hybrid issue search fell back to lexical search

{ul
 {- [`QUOTED_TEXT]: Query contains quoted text requiring exact matches}
 {- [`NO_TEXT_TERMS]: Query has only qualifiers and no free text terms}
 {- [`SERVER_ERROR]: Embedding generation failed or timed out}
 {- [`ONLY_NON_SEMANTIC_FIELDS_REQUESTED]: Query uses an in: qualifier targeting non-semantic fields}
 {- [`OR_BOOLEAN_NOT_SUPPORTED]: Query contains OR operators (nested boolean qualifiers)}
 {- [`NON_ISSUE_TARGET]: Query targets non-issue types (e.g., pull requests)}
 {- [`NO_ACCESSIBLE_REPOS]: Scoped query resolved to zero accessible repositories}} *)

type t = Types.lexical_fallback_reason

let to_string : t -> string = function
  | `QUOTED_TEXT -> "QUOTED_TEXT"
  | `NO_TEXT_TERMS -> "NO_TEXT_TERMS"
  | `SERVER_ERROR -> "SERVER_ERROR"
  | `ONLY_NON_SEMANTIC_FIELDS_REQUESTED -> "ONLY_NON_SEMANTIC_FIELDS_REQUESTED"
  | `OR_BOOLEAN_NOT_SUPPORTED -> "OR_BOOLEAN_NOT_SUPPORTED"
  | `NON_ISSUE_TARGET -> "NON_ISSUE_TARGET"
  | `NO_ACCESSIBLE_REPOS -> "NO_ACCESSIBLE_REPOS"
  | `Unknown s -> s

let of_string : string -> t = function
  | "QUOTED_TEXT" -> `QUOTED_TEXT
  | "NO_TEXT_TERMS" -> `NO_TEXT_TERMS
  | "SERVER_ERROR" -> `SERVER_ERROR
  | "ONLY_NON_SEMANTIC_FIELDS_REQUESTED" -> `ONLY_NON_SEMANTIC_FIELDS_REQUESTED
  | "OR_BOOLEAN_NOT_SUPPORTED" -> `OR_BOOLEAN_NOT_SUPPORTED
  | "NON_ISSUE_TARGET" -> `NON_ISSUE_TARGET
  | "NO_ACCESSIBLE_REPOS" -> `NO_ACCESSIBLE_REPOS
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"LexicalFallbackReason" ~dec:of_string ~enc:to_string
         Jsont.string))
