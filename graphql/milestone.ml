(** The object type [Milestone].

Represents a Milestone object on a given repository. *)

open Graphql_select

type t = Types.milestone

(** Indicates if the object is closed (definition of closed may depend on type) *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** Identifies the number of closed issues associated with the milestone. *)
let closed_issue_count : (int, t) Selection.t =
  Field.scalar "closedIssueCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the actor who created the milestone. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** Identifies the description of the milestone. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The HTML rendered description of the milestone using GitHub Flavored Markdown. *)
let description_html : (string option, t) Selection.t =
  Field.scalar "descriptionHTML" "String" Field.named Jsont.string

(** Identifies the due date of the milestone. *)
let due_on : (Ptime.t option, t) Selection.t =
  Field.scalar "dueOn" "DateTime" Field.named Scalar.date_time

(** The Node ID of the Milestone object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of issues associated with the milestone.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let issues ?order_by ?labels ?states ?filter_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "issues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "states" "[IssueState!]" (Jsont.list Issue_state.jsont) states;
        Field.opt "filterBy" "IssueFilters" Input.jsont
          (filter_by : Types.issue_filters option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the number of the milestone. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the number of open issues associated with the milestone. *)
let open_issue_count : (int, t) Selection.t =
  Field.scalar "openIssueCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the percentage complete for the milestone *)
let progress_percentage : (float, t) Selection.t =
  Field.scalar "progressPercentage" "Float" Field.(non_null named) Jsont.number

(** A list of pull requests associated with the milestone.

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
let pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by ?after
    ?before ?first ?last (sel : ('a, Types.pull_request_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "pullRequests" "PullRequestConnection"
    Field.(non_null named)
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

(** The repository associated with this milestone. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this milestone *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the state of the milestone. *)
let state : (Types.milestone_state, t) Selection.t =
  Field.scalar "state" "MilestoneState"
    Field.(non_null named)
    Milestone_state.jsont

(** Identifies the title of the milestone. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this milestone *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** [issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let issues_paged ?order_by ?labels ?states ?filter_by ?after ?first
    (sel : ('a, Types.issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Milestone"
    (fun after ->
      issues ?order_by ?labels ?states ?filter_by ?after ?first
        (Connection.page sel))
    after

(** [pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pull_requests_paged ?states ?labels ?head_ref_name ?base_ref_name ?order_by
    ?after ?first (sel : ('a, Types.pull_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Milestone"
    (fun after ->
      pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by
        ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Milestone] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Milestone" sel ids
