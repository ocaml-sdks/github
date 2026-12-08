(** The object type [CreatedCommitContributionConnection].

The connection type for CreatedCommitContribution. *)

open Graphql_select

type t = Types.created_commit_contribution_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.created_commit_contribution_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "CreatedCommitContributionEdge" Field.(list named) sel

(** Identifies the total count of commits across days and repositories in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
