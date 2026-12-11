(** The object type [PinnedDiscussion].

A Pinned Discussion is a discussion pinned to a repository's index page. *)

open Graphql_select

type t = Types.pinned_discussion

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The discussion that was pinned. *)
let discussion (sel : ('a, Types.discussion) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "discussion" "Discussion" Field.(non_null named) sel

(** Color stops of the chosen gradient *)
let gradient_stop_colors : (string list, t) Selection.t =
  Field.scalar "gradientStopColors" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** The Node ID of the PinnedDiscussion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Background texture pattern *)
let pattern : (Types.pinned_discussion_pattern, t) Selection.t =
  Field.scalar "pattern" "PinnedDiscussionPattern"
    Field.(non_null named)
    Pinned_discussion_pattern.jsont

(** The actor that pinned this discussion. *)
let pinned_by (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "pinnedBy" "Actor" Field.(non_null named) sel

(** Preconfigured background gradient option *)
let preconfigured_gradient :
    (Types.pinned_discussion_gradient option, t) Selection.t =
  Field.scalar "preconfiguredGradient" "PinnedDiscussionGradient" Field.named
    Pinned_discussion_gradient.jsont

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [PinnedDiscussion] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PinnedDiscussion" sel ids
