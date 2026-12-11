(** The object type [Workflow].

A workflow contains meta information about an Actions workflow file. *)

open Graphql_select

type t = Types.workflow

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the Workflow object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the workflow. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this workflow *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The runs of the workflow.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the connection}} *)
let runs ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.workflow_run_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "runs" "WorkflowRunConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "WorkflowRunOrder" Input.jsont
          (order_by : Types.workflow_run_order option);
      ]
    sel

(** The state of the workflow. *)
let state : (Types.workflow_state, t) Selection.t =
  Field.scalar "state" "WorkflowState"
    Field.(non_null named)
    Workflow_state.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this workflow *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [runs] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the connection}} *)
let runs_paged ?after ?first ?order_by
    (sel : ('a, Types.workflow_run) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Workflow"
    (fun after -> runs ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Workflow] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Workflow" sel ids
