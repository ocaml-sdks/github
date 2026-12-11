(** The object type [StatusCheckRollup].

Represents the rollup for both the check runs and status for a commit. *)

open Graphql_select

type t = Types.status_check_rollup

(** The commit the status and check runs are attached to. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** A list of status contexts and check runs for this commit.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let contexts ?after ?before ?first ?last
    (sel : ('a, Types.status_check_rollup_context_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "contexts" "StatusCheckRollupContextConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the StatusCheckRollup object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The combined status for the commit. *)
let state : (Types.status_state, t) Selection.t =
  Field.scalar "state" "StatusState" Field.(non_null named) Status_state.jsont

(** [contexts] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let contexts_paged ?after ?first
    (sel : ('a, Types.status_check_rollup_context) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"StatusCheckRollup"
    (fun after -> contexts ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [StatusCheckRollup] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"StatusCheckRollup" sel ids
