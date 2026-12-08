(** The object type [TextMatch].

A text match within a search result. *)

open Graphql_select

type t = Types.text_match

(** The specific text fragment within the property matched on. *)
let fragment : (string, t) Selection.t =
  Field.scalar "fragment" "String" Field.(non_null named) Jsont.string

(** Highlights within the matched fragment. *)
let highlights (sel : ('a, Types.text_match_highlight) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "highlights" "TextMatchHighlight"
    Field.(non_null (list (non_null named)))
    sel

(** The property matched on. *)
let property : (string, t) Selection.t =
  Field.scalar "property" "String" Field.(non_null named) Jsont.string
