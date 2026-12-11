(** The object type [Label].

A label for categorizing Issues, Pull Requests, Milestones, or Discussions with a given Repository. *)

open Graphql_select

type t = Types.label

(** Identifies the label color. *)
let color : (string, t) Selection.t =
  Field.scalar "color" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the label was created. *)
let created_at : (Ptime.t option, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.named Scalar.date_time

(** A brief description of this label. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the Label object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Indicates whether or not this is a default label. *)
let is_default : (bool, t) Selection.t =
  Field.scalar "isDefault" "Boolean" Field.(non_null named) Jsont.bool

(** A list of issues associated with this label.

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

(** Identifies the label name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A list of pull requests associated with this label.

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

(** The repository associated with this label. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this label. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the label was last updated. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time

(** The HTTP URL for this label. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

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
  Page.field ~typename:"Label"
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
  Page.field ~typename:"Label"
    (fun after ->
      pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by
        ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Label] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Label" sel ids
