(** The object type [DeploymentProtectionRule].

A protection rule. *)

open Graphql_select

type t = Types.deployment_protection_rule

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Whether deployments to this environment can be approved by the user who created the deployment. *)
let prevent_self_review : (bool option, t) Selection.t =
  Field.scalar "preventSelfReview" "Boolean" Field.named Jsont.bool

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

(** The timeout in minutes for this protection rule. *)
let timeout : (int, t) Selection.t =
  Field.scalar "timeout" "Int" Field.(non_null named) Scalar.small_int

(** The type of protection rule. *)
let type_ : (Types.deployment_protection_rule_type, t) Selection.t =
  Field.scalar "type" "DeploymentProtectionRuleType"
    Field.(non_null named)
    Deployment_protection_rule_type.jsont
