(** The object type [DeploymentReview].

A deployment review. *)

open Graphql_select

type t = Types.deployment_review

(** The comment the user left. *)
let comment : (string, t) Selection.t =
  Field.scalar "comment" "String" Field.(non_null named) Jsont.string

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The environments approved or rejected

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let environments ?after ?before ?first ?last
    (sel : ('a, Types.environment_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "environments" "EnvironmentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the DeploymentReview object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The decision of the user. *)
let state : (Types.deployment_review_state, t) Selection.t =
  Field.scalar "state" "DeploymentReviewState"
    Field.(non_null named)
    Deployment_review_state.jsont

(** The user that reviewed the deployment. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel

(** [environments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let environments_paged ?after ?first (sel : ('a, Types.environment) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"DeploymentReview"
    (fun after -> environments ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [DeploymentReview] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DeploymentReview" sel ids
