(** The object type [CheckSuite].

A check suite. *)

open Graphql_select

type t = Types.check_suite

(** The GitHub App which created this check suite. *)
let app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.obj "app" "App" Field.named sel

(** The name of the branch for this check suite. *)
let branch (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "branch" "Ref" Field.named sel

(** The check runs associated with a check suite.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [filter_by]: Filters the check runs by this type.}} *)
let check_runs ?after ?before ?first ?last ?filter_by
    (sel : ('a, Types.check_run_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "checkRuns" "CheckRunConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "filterBy" "CheckRunFilter" Input.jsont
          (filter_by : Types.check_run_filter option);
      ]
    sel

(** The commit for this check suite *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a, t) Selection.t =
  Field.obj "commit" "Commit" Field.(non_null named) sel

(** The conclusion of this check suite. *)
let conclusion : (Types.check_conclusion_state option, t) Selection.t =
  Field.scalar "conclusion" "CheckConclusionState" Field.named
    Check_conclusion_state.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user who triggered the check suite. *)
let creator (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "User" Field.named sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the CheckSuite object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of open pull requests matching the check suite.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let matching_pull_requests ?states ?labels ?head_ref_name ?base_ref_name
    ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "matchingPullRequests" "PullRequestConnection" Field.named
    ~args:
      [
        Field.opt "states" "[PullRequestState!]"
          (Jsont.list Pull_request_state.jsont)
          states;
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "headRefName" "String" Jsont.string head_ref_name;
        Field.opt "baseRefName" "String" Jsont.string base_ref_name;
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The push that triggered this check suite. *)
let push (sel : ('a, Types.push) Selection.t) : ('a option, t) Selection.t =
  Field.obj "push" "Push" Field.named sel

(** The repository associated with this check suite. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this check suite *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The status of this check suite. *)
let status : (Types.check_status_state, t) Selection.t =
  Field.scalar "status" "CheckStatusState"
    Field.(non_null named)
    Check_status_state.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this check suite *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The workflow run associated with this check suite. *)
let workflow_run (sel : ('a, Types.workflow_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "workflowRun" "WorkflowRun" Field.named sel

(** [check_runs] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [filter_by]: Filters the check runs by this type.}} *)
let check_runs_paged ?after ?first ?filter_by
    (sel : ('a, Types.check_run) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"CheckSuite"
    (fun after ->
      Connection.or_empty
        (check_runs ?after ?first ?filter_by (Connection.page sel)))
    after

(** [matching_pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let matching_pull_requests_paged ?states ?labels ?head_ref_name ?base_ref_name
    ?order_by ?after ?first (sel : ('a, Types.pull_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"CheckSuite"
    (fun after ->
      Connection.or_empty
        (matching_pull_requests ?states ?labels ?head_ref_name ?base_ref_name
           ?order_by ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [CheckSuite] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CheckSuite" sel ids
