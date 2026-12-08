(** The object type [RepositoryRulesetBypassActorConnection].

The connection type for RepositoryRulesetBypassActor. *)

open Graphql_select

type t = Types.repository_ruleset_bypass_actor_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.repository_ruleset_bypass_actor_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "RepositoryRulesetBypassActorEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
