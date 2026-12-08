(** The enum [IssueSearchType].

Type of issue search performed

{ul
 {- [`LEXICAL]: Lexical (keyword-based) search}
 {- [`SEMANTIC]: Semantic (meaning-based) search using embeddings}
 {- [`HYBRID]: Hybrid search combining lexical and semantic approaches}} *)

type t = Types.issue_search_type

let to_string : t -> string = function
  | `LEXICAL -> "LEXICAL"
  | `SEMANTIC -> "SEMANTIC"
  | `HYBRID -> "HYBRID"
  | `Unknown s -> s

let of_string : string -> t = function
  | "LEXICAL" -> `LEXICAL
  | "SEMANTIC" -> `SEMANTIC
  | "HYBRID" -> `HYBRID
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueSearchType" ~dec:of_string ~enc:to_string
         Jsont.string))
