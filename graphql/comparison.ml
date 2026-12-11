(** The object type [Comparison].

Represents a comparison between two commit revisions. *)

open Graphql_select

type t = Types.comparison

(** The number of commits ahead of the base branch. *)
let ahead_by : (int, t) Selection.t =
  Field.scalar "aheadBy" "Int" Field.(non_null named) Scalar.small_int

(** The base revision of this comparison. *)
let base_target (sel : ('a, Types.git_object) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "baseTarget" "GitObject" Field.(non_null named) sel

(** The number of commits behind the base branch. *)
let behind_by : (int, t) Selection.t =
  Field.scalar "behindBy" "Int" Field.(non_null named) Scalar.small_int

(** The commits which compose this comparison.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let commits ?after ?before ?first ?last
    (sel : ('a, Types.comparison_commit_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "commits" "ComparisonCommitConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The head revision of this comparison. *)
let head_target (sel : ('a, Types.git_object) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "headTarget" "GitObject" Field.(non_null named) sel

(** The Node ID of the Comparison object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The status of this comparison. *)
let status : (Types.comparison_status, t) Selection.t =
  Field.scalar "status" "ComparisonStatus"
    Field.(non_null named)
    Comparison_status.jsont

(** [commits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let commits_paged ?after ?first (sel : ('a, Types.commit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Comparison"
    (fun after -> commits ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Comparison] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Comparison" sel ids
