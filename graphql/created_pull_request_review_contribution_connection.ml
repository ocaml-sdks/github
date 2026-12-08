(** The object type [CreatedPullRequestReviewContributionConnection].

The connection type for CreatedPullRequestReviewContribution. *)

open Graphql_select

type t = Types.created_pull_request_review_contribution_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges
    (sel :
      ('a, Types.created_pull_request_review_contribution_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "CreatedPullRequestReviewContributionEdge"
    Field.(list named)
    sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
