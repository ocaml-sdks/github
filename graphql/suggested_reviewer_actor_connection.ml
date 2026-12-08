(** The object type [SuggestedReviewerActorConnection].

A suggestion to review a pull request based on an actor's commit history, review comments, and integrations. *)

open Graphql_select

type t = Types.suggested_reviewer_actor_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.suggested_reviewer_actor_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "SuggestedReviewerActorEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
