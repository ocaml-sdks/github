(** The object type [MergedEvent].

Represents a 'merged' event on a given pull request. *)

open Graphql_select

type t = Types.merged_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the commit associated with the [merge] event. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the MergedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the Ref associated with the [merge] event. *)
let merge_ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "mergeRef" "Ref" Field.named sel

(** Identifies the name of the Ref associated with the [merge] event. *)
let merge_ref_name : (string, t) Selection.t =
  Field.scalar "mergeRefName" "String" Field.(non_null named) Jsont.string

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The HTTP path for this merged event. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this merged event. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [MergedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MergedEvent" sel ids
