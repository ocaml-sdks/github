(** The object type [Push].

A Git push. *)

open Graphql_select

type t = Types.push

(** The Node ID of the Push object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The SHA after the push *)
let next_sha : (Types.git_object_id option, t) Selection.t =
  Field.scalar "nextSha" "GitObjectID" Field.named Git_object_id.jsont

(** The permalink for this push. *)
let permalink : (Types.uri, t) Selection.t =
  Field.scalar "permalink" "URI" Field.(non_null named) Uri.jsont

(** The SHA before the push *)
let previous_sha : (Types.git_object_id option, t) Selection.t =
  Field.scalar "previousSha" "GitObjectID" Field.named Git_object_id.jsont

(** The actor who pushed *)
let pusher (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "pusher" "Actor" Field.(non_null named) sel

(** The repository that was pushed to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [Push] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Push" sel ids
