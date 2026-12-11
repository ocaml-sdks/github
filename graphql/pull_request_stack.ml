(** The object type [PullRequestStack].

A stack of PullRequests *)

open Graphql_select

type t = Types.pull_request_stack

(** The branch that the stack's pull requests target *)
let base_ref_name : (string, t) Selection.t =
  Field.scalar "baseRefName" "String" Field.(non_null named) Jsont.string

(** The entries in the stack

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let entries ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_stack_entry_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "entries" "PullRequestStackEntryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the PullRequestStack object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A number uniquely identifying the stack within its repository *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The total number of pull requests in the stack *)
let size : (int64, t) Selection.t =
  Field.scalar "size" "Int" Field.(non_null named) Scalar.int

(** [entries] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let entries_paged ?after ?first
    (sel : ('a, Types.pull_request_stack_entry) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequestStack"
    (fun after -> entries ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [PullRequestStack] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestStack" sel ids
