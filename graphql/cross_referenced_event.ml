(** The object type [CrossReferencedEvent].

Represents a mention made by one issue or pull request to another. *)

open Graphql_select

type t = Types.cross_referenced_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the CrossReferencedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Reference originated in a different repository. *)
let is_cross_repository : (bool, t) Selection.t =
  Field.scalar "isCrossRepository" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies when the reference was made. *)
let referenced_at : (Ptime.t, t) Selection.t =
  Field.scalar "referencedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP path for this pull request. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Issue or pull request that made the reference. *)
let source (sel : ('a, Types.referenced_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "source" "ReferencedSubject" Field.(non_null named) sel

(** Issue or pull request to which the reference was made. *)
let target (sel : ('a, Types.referenced_subject) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "target" "ReferencedSubject" Field.(non_null named) sel

(** The HTTP URL for this pull request. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Checks if the target will be closed when the source is merged. *)
let will_close_target : (bool, t) Selection.t =
  Field.scalar "willCloseTarget" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [CrossReferencedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CrossReferencedEvent" sel ids
