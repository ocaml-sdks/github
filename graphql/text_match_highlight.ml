(** The object type [TextMatchHighlight].

Represents a single highlight in a search result match. *)

open Graphql_select

type t = Types.text_match_highlight

(** The indice in the fragment where the matched text begins. *)
let begin_indice : (int, t) Selection.t =
  Field.scalar "beginIndice" "Int" Field.(non_null named) Scalar.small_int

(** The indice in the fragment where the matched text ends. *)
let end_indice : (int, t) Selection.t =
  Field.scalar "endIndice" "Int" Field.(non_null named) Scalar.small_int

(** The text matched. *)
let text : (string, t) Selection.t =
  Field.scalar "text" "String" Field.(non_null named) Jsont.string
