(** The object type [DeploymentReviewEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.deployment_review_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.deployment_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "DeploymentReview" Field.named sel
