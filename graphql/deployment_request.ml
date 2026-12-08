(** The object type [DeploymentRequest].

A request to deploy a workflow run to an environment. *)

open Graphql_select

type t = Types.deployment_request

(** Whether or not the current user can approve the deployment *)
let current_user_can_approve : (bool, t) Selection.t =
  Field.scalar "currentUserCanApprove" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The target environment of the deployment *)
let environment (sel : ('a, Types.environment) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "environment" "Environment" Field.(non_null named) sel

(** The teams or users that can review the deployment

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let reviewers ?after ?before ?first ?last
    (sel : ('a, Types.deployment_reviewer_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "reviewers" "DeploymentReviewerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The wait timer in minutes configured in the environment *)
let wait_timer : (int, t) Selection.t =
  Field.scalar "waitTimer" "Int" Field.(non_null named) Scalar.small_int

(** The wait timer in minutes configured in the environment *)
let wait_timer_started_at : (Ptime.t option, t) Selection.t =
  Field.scalar "waitTimerStartedAt" "DateTime" Field.named Scalar.date_time
