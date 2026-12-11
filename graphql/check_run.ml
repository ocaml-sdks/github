(** The object type [CheckRun].

A check run. *)

open Graphql_select

type t = Types.check_run

(** The check run's annotations

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let annotations ?after ?before ?first ?last
    (sel : ('a, Types.check_annotation_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "annotations" "CheckAnnotationConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The check suite that this run is a part of. *)
let check_suite (sel : ('a, Types.check_suite) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "checkSuite" "CheckSuite" Field.(non_null named) sel

(** Identifies the date and time when the check run was completed. *)
let completed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "completedAt" "DateTime" Field.named Scalar.date_time

(** The conclusion of the check run. *)
let conclusion : (Types.check_conclusion_state option, t) Selection.t =
  Field.scalar "conclusion" "CheckConclusionState" Field.named
    Check_conclusion_state.jsont

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The corresponding deployment for this job, if any *)
let deployment (sel : ('a, Types.deployment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "deployment" "Deployment" Field.named sel

(** The URL from which to find full details of the check run on the integrator's site. *)
let details_url : (Types.uri option, t) Selection.t =
  Field.scalar "detailsUrl" "URI" Field.named Uri.jsont

(** A reference for the check run on the integrator's system. *)
let external_id : (string option, t) Selection.t =
  Field.scalar "externalId" "String" Field.named Jsont.string

(** The Node ID of the CheckRun object *)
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

(** The name of the check for this check run. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Information about a pending deployment, if any, in this check run *)
let pending_deployment_request
    (sel : ('a, Types.deployment_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pendingDeploymentRequest" "DeploymentRequest" Field.named sel

(** The permalink to the check run summary. *)
let permalink : (Types.uri, t) Selection.t =
  Field.scalar "permalink" "URI" Field.(non_null named) Uri.jsont

(** The repository associated with this check run. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this check run. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the check run was started. *)
let started_at : (Ptime.t option, t) Selection.t =
  Field.scalar "startedAt" "DateTime" Field.named Scalar.date_time

(** The current status of the check run. *)
let status : (Types.check_status_state, t) Selection.t =
  Field.scalar "status" "CheckStatusState"
    Field.(non_null named)
    Check_status_state.jsont

(** The check run's steps

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [number]: Step number}} *)
let steps ?after ?before ?first ?last ?number
    (sel : ('a, Types.check_step_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "steps" "CheckStepConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "number" "Int" Scalar.small_int number;
      ]
    sel

(** A string representing the check run's summary *)
let summary : (string option, t) Selection.t =
  Field.scalar "summary" "String" Field.named Jsont.string

(** A string representing the check run's text *)
let text : (string option, t) Selection.t =
  Field.scalar "text" "String" Field.named Jsont.string

(** A string representing the check run *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string

(** The HTTP URL for this check run. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [annotations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let annotations_paged ?after ?first
    (sel : ('a, Types.check_annotation) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"CheckRun"
    (fun after ->
      Connection.or_empty (annotations ?after ?first (Connection.page sel)))
    after

(** [steps] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [number]: Step number}} *)
let steps_paged ?after ?first ?number (sel : ('a, Types.check_step) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"CheckRun"
    (fun after ->
      Connection.or_empty (steps ?after ?first ?number (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [CheckRun] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CheckRun" sel ids
