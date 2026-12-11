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

(** [lookup sel ids] is [sel] on the objects of type [LinkedBranch] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"LinkedBranch" sel ids
