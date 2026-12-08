(** The object type [ViewerHovercardContext].

A hovercard context with a message describing how the viewer is related. *)

open Graphql_select

type t = Types.viewer_hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string

(** Identifies the user who is related to this context. *)
let viewer (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "viewer" "User" Field.(non_null named) sel
