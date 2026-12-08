(** The object type [GenericHovercardContext].

A generic hovercard context with a message and icon *)

open Graphql_select

type t = Types.generic_hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string
