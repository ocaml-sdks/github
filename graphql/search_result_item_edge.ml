(** The object type [SearchResultItemEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.search_result_item_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.search_result_item) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "SearchResultItem" Field.named sel

(** Text matches on the result found. *)
let text_matches (sel : ('a, Types.text_match) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "textMatches" "TextMatch" Field.(list named) sel
