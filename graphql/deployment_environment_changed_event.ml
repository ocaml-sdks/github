(** The object type [DeploymentEnvironmentChangedEvent].

Represents a 'deployment_environment_changed' event on a given pull request. *)

open Graphql_select

type t = Types.deployment_environment_changed_event

(** Identifies the actor who performed the event. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The deployment status that updated the deployment environment. *)
let deployment_status (sel : ('a, Types.deployment_status) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "deploymentStatus" "DeploymentStatus" Field.(non_null named) sel

(** The Node ID of the DeploymentEnvironmentChangedEvent object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** PullRequest referenced by event. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [DeploymentEnvironmentChangedEvent] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DeploymentEnvironmentChangedEvent" sel ids
