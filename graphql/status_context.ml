(** The object type [StatusContext].

Represents an individual commit status context *)

open Graphql_select

type t = Types.status_context

(** The avatar of the OAuth application or the user that created the status

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri option, t) Selection.t =
  Field.scalar "avatarUrl" "URI" Field.named
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** This commit this status context is attached to. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** The name of this status context. *)
let context : (string, t) Selection.t =
  Field.scalar "context" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created this status context. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** The description for this status context. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the StatusContext object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this is required to pass before merging for a specific pull request.

{ul
 {- [pull_request_id]: The id of the pull request this is required for}
 {- [pull_request_number]: The number of the pull request this is required for}} *)
let is_required ?pull_request_id ?pull_request_number () : (bool, t) Selection.t
    =
  Field.scalar "isRequired" "Boolean"
    Field.(non_null named)
    ~args:
      [
        Field.opt "pullRequestId" "ID" Id.jsont pull_request_id;
        Field.opt "pullRequestNumber" "Int" Scalar.small_int pull_request_number;
      ]
    Jsont.bool

(** The state of this status context. *)
let state : (Types.status_state, t) Selection.t =
  Field.scalar "state" "StatusState" Field.(non_null named) Status_state.jsont

(** The URL for this status context. *)
let target_url : (Types.uri option, t) Selection.t =
  Field.scalar "targetUrl" "URI" Field.named Uri.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [StatusContext] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"StatusContext" sel ids
