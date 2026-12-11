(** The object type [WorkflowRun].

A workflow run. *)

open Graphql_select

type t = Types.workflow_run

(** The check suite this workflow run belongs to. *)
let check_suite (sel : ('a, Types.check_suite) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "checkSuite" "CheckSuite" Field.(non_null named) sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The log of deployment reviews

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let deployment_reviews ?after ?before ?first ?last
    (sel : ('a, Types.deployment_review_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "deploymentReviews" "DeploymentReviewConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The human-readable title of the workflow run. *)
let display_title : (string option, t) Selection.t =
  Field.scalar "displayTitle" "String" Field.named Jsont.string

(** The event that triggered the workflow run *)
let event : (string, t) Selection.t =
  Field.scalar "event" "String" Field.(non_null named) Jsont.string

(** The workflow file *)
let file (sel : ('a, Types.workflow_run_file) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "file" "WorkflowRunFile" Field.named sel

(** The Node ID of the WorkflowRun object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The pending deployment requests of all check runs in this workflow run

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pending_deployment_requests ?after ?before ?first ?last
    (sel : ('a, Types.deployment_request_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pendingDeploymentRequests" "DeploymentRequestConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The HTTP path for this workflow run *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The attempt number of this workflow run. *)
let run_attempt : (int, t) Selection.t =
  Field.scalar "runAttempt" "Int" Field.(non_null named) Scalar.small_int

(** A number that uniquely identifies this workflow run in its parent workflow. *)
let run_number : (int, t) Selection.t =
  Field.scalar "runNumber" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this workflow run *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The workflow executed in this workflow run. *)
let workflow (sel : ('a, Types.workflow) Selection.t) : ('a, t) Selection.t =
  Field.obj "workflow" "Workflow" Field.(non_null named) sel

(** [deployment_reviews] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let deployment_reviews_paged ?after ?first
    (sel : ('a, Types.deployment_review) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"WorkflowRun"
    (fun after -> deployment_reviews ?after ?first (Connection.page sel))
    after

(** [pending_deployment_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pending_deployment_requests_paged ?after ?first
    (sel : ('a, Types.deployment_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"WorkflowRun"
    (fun after ->
      pending_deployment_requests ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [WorkflowRun] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"WorkflowRun" sel ids
