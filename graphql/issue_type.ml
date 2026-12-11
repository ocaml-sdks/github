(** The object type [IssueType].

Represents the type of Issue. *)

open Graphql_select

type t = Types.issue_type

(** The issue type's color. *)
let color : (Types.issue_type_color, t) Selection.t =
  Field.scalar "color" "IssueTypeColor"
    Field.(non_null named)
    Issue_type_color.jsont

(** The issue type's description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the IssueType object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The issue type's enabled state. *)
let is_enabled : (bool, t) Selection.t =
  Field.scalar "isEnabled" "Boolean" Field.(non_null named) Jsont.bool

include (
  struct
    let is_private : (bool, t) Selection.t =
      Field.scalar "isPrivate" "Boolean" Field.(non_null named) Jsont.bool
  end :
    sig
      val is_private : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Private issue types are being deprecated and can no longer be \
         created. Removal on 2025-04-01 UTC."]
      (** Whether the issue type is publicly visible. *)
    end)

(** The issues with this issue type in the given repository.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [repository_id]: Target repository to load the issues from.}} *)
let issues ?order_by ?labels ?states ?filter_by ?after ?before ?first ?last
    ~repository_id (sel : ('a, Types.issue_connection) Selection.t) :
    ('a, t) Selection.t =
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
        Field.arg "repositoryId" "ID!" Id.jsont repository_id;
      ]
    sel

(** The issue type's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** An ordered list of issue fields pinned to this type. *)
let pinned_fields (sel : ('a, Types.issue_fields) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "pinnedFields" "IssueFields" Field.(list (non_null named)) sel

(** [issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [repository_id]: Target repository to load the issues from.}} *)
let issues_paged ?order_by ?labels ?states ?filter_by ?after ?first
    ~repository_id (sel : ('a, Types.issue) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"IssueType"
    (fun after ->
      issues ?order_by ?labels ?states ?filter_by ?after ?first ~repository_id
        (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [IssueType] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IssueType" sel ids
