(** The object type [Deployment].

Represents triggered deployment instance. *)

open Graphql_select

type t = Types.deployment

(** Identifies the commit sha of the deployment. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** Identifies the oid of the deployment commit, even if the commit has been deleted. *)
let commit_oid : (string, t) Selection.t =
  Field.scalar "commitOid" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the actor who triggered the deployment. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "creator" "Actor" Field.(non_null named) sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The deployment description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The latest environment to which this deployment was made. *)
let environment : (string option, t) Selection.t =
  Field.scalar "environment" "String" Field.named Jsont.string

(** The Node ID of the Deployment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The latest environment to which this deployment was made. *)
let latest_environment : (string option, t) Selection.t =
  Field.scalar "latestEnvironment" "String" Field.named Jsont.string

(** The latest status of this deployment. *)
let latest_status (sel : ('a, Types.deployment_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestStatus" "DeploymentStatus" Field.named sel

(** The original environment to which this deployment was made. *)
let original_environment : (string option, t) Selection.t =
  Field.scalar "originalEnvironment" "String" Field.named Jsont.string

(** Extra information that a deployment system might need. *)
let payload : (string option, t) Selection.t =
  Field.scalar "payload" "String" Field.named Jsont.string

(** Identifies the Ref of the deployment, if the deployment was created by ref. *)
let ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "ref" "Ref" Field.named sel

(** Identifies the repository associated with the deployment. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The current state of the deployment. *)
let state : (Types.deployment_state option, t) Selection.t =
  Field.scalar "state" "DeploymentState" Field.named Deployment_state.jsont

(** A list of statuses associated with the deployment.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let statuses ?after ?before ?first ?last
    (sel : ('a, Types.deployment_status_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "statuses" "DeploymentStatusConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The deployment task. *)
let task : (string option, t) Selection.t =
  Field.scalar "task" "String" Field.named Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let statuses_paged ?after ?first
    (sel : ('a, Types.deployment_status) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Deployment"
    (fun after ->
      Connection.or_empty (statuses ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [Deployment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Deployment" sel ids
