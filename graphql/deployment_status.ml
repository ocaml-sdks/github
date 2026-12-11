(** The object type [DeploymentStatus].

Describes the status of a given deployment attempt. *)

open Graphql_select

type t = Types.deployment_status

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the actor who triggered the deployment. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "creator" "Actor" Field.(non_null named) sel

(** Identifies the deployment associated with status. *)
let deployment (sel : ('a, Types.deployment) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "deployment" "Deployment" Field.(non_null named) sel

(** Identifies the description of the deployment. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** Identifies the environment of the deployment at the time of this deployment status *)
let environment : (string option, t) Selection.t =
  Field.scalar "environment" "String" Field.named Jsont.string

(** Identifies the environment URL of the deployment. *)
let environment_url : (Types.uri option, t) Selection.t =
  Field.scalar "environmentUrl" "URI" Field.named Uri.jsont

(** The Node ID of the DeploymentStatus object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the log URL of the deployment. *)
let log_url : (Types.uri option, t) Selection.t =
  Field.scalar "logUrl" "URI" Field.named Uri.jsont

(** Identifies the current state of the deployment. *)
let state : (Types.deployment_status_state, t) Selection.t =
  Field.scalar "state" "DeploymentStatusState"
    Field.(non_null named)
    Deployment_status_state.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [DeploymentStatus] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DeploymentStatus" sel ids
