(** The object type [LinkedBranch].

A branch linked to an issue. *)

open Graphql_select

type t = Types.linked_branch

(** The Node ID of the LinkedBranch object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The branch's ref. *)
let ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "ref" "Ref" Field.named sel
