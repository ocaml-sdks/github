(** The object type [SearchResultItemConnection].

A list of results that matched against a search query. Regardless of the number of matches, a maximum of 1,000 results will be available across all types, potentially split across many pages. *)

open Graphql_select

type t = Types.search_result_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The total number of pieces of code that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let code_count : (int, t) Selection.t =
  Field.scalar "codeCount" "Int" Field.(non_null named) Scalar.small_int

(** The total number of discussions that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let discussion_count : (int, t) Selection.t =
  Field.scalar "discussionCount" "Int" Field.(non_null named) Scalar.small_int

(** A list of edges. *)
let edges (sel : ('a, Types.search_result_item_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "SearchResultItemEdge" Field.(list named) sel

(** The total number of issues that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let issue_count : (int, t) Selection.t =
  Field.scalar "issueCount" "Int" Field.(non_null named) Scalar.small_int

(** The type of search that was performed for issues (lexical, semantic, or hybrid) *)
let issue_search_type : (Types.issue_search_type option, t) Selection.t =
  Field.scalar "issueSearchType" "IssueSearchType" Field.named
    Issue_search_type.jsont

(** When a semantic or hybrid search falls back to lexical, the reasons why the fallback occurred. *)
let lexical_fallback_reason :
    (Types.lexical_fallback_reason list option, t) Selection.t =
  Field.scalar "lexicalFallbackReason" "LexicalFallbackReason"
    Field.(list (non_null named))
    Lexical_fallback_reason.jsont

(** The total number of repositories that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let repository_count : (int, t) Selection.t =
  Field.scalar "repositoryCount" "Int" Field.(non_null named) Scalar.small_int

(** The total number of users that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let user_count : (int, t) Selection.t =
  Field.scalar "userCount" "Int" Field.(non_null named) Scalar.small_int

(** The total number of wiki pages that matched the search query. Regardless of the total number of matches, a maximum of 1,000 results will be available across all types. *)
let wiki_count : (int, t) Selection.t =
  Field.scalar "wikiCount" "Int" Field.(non_null named) Scalar.small_int
