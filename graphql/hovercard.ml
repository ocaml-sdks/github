(** The object type [Hovercard].

Detail needed to display a hovercard for a user *)

open Graphql_select

type t = Types.hovercard

(** Each of the contexts for this hovercard *)
let contexts (sel : ('a, Types.hovercard_context) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "contexts" "HovercardContext"
    Field.(non_null (list (non_null named)))
    sel
