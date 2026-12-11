(** The object type [Ref].

Represents a Git reference. *)

open Graphql_select

type t = Types.ref_2

(** A list of pull requests with this ref as the head ref.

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
let associated_pull_requests ?states ?labels ?head_ref_name ?base_ref_name
    ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "associatedPullRequests" "PullRequestConnection"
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

(** Branch protection rules for this ref *)
let branch_protection_rule
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "branchProtectionRule" "BranchProtectionRule" Field.named sel

(** Compares the current ref as a base ref to another head ref, if the comparison can be made.

{ul
 {- [head_ref]: The head ref to compare against.}} *)
let compare ~head_ref (sel : ('a, Types.comparison) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "compare" "Comparison" Field.named
    ~args:[ Field.arg "headRef" "String!" Jsont.string head_ref ]
    sel

(** The Node ID of the Ref object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The ref name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The ref's prefix, such as [refs/heads/] or [refs/tags/]. *)
let prefix : (string, t) Selection.t =
  Field.scalar "prefix" "String" Field.(non_null named) Jsont.string

(** Branch protection rules that are viewable by non-admins *)
let ref_update_rule (sel : ('a, Types.ref_update_rule) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "refUpdateRule" "RefUpdateRule" Field.named sel

(** The repository the ref belongs to. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** A list of rules from active Repository and Organization rulesets that apply to this ref.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for repository rules.}} *)
let rules ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.repository_rule_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "rules" "RepositoryRuleConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "RepositoryRuleOrder" Input.jsont
          (order_by : Types.repository_rule_order option);
      ]
    sel

(** The object the ref points to. Returns null when object does not exist. *)
let target (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "target" "GitObject" Field.named sel

(** [associated_pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let associated_pull_requests_paged ?states ?labels ?head_ref_name ?base_ref_name
    ?order_by ?after ?first (sel : ('a, Types.pull_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Ref"
    (fun after ->
      associated_pull_requests ?states ?labels ?head_ref_name ?base_ref_name
        ?order_by ?after ?first (Connection.page sel))
    after

(** [rules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for repository rules.}} *)
let rules_paged ?after ?first ?order_by
    (sel : ('a, Types.repository_rule) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Ref"
    (fun after ->
      Connection.or_empty (rules ?after ?first ?order_by (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [Ref] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Ref" sel ids
