(** The object type [ReactionConnection].

A list of reactions that have been left on the subject. *)

open Graphql_select

type t = Types.reaction_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.reaction_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "ReactionEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** Whether or not the authenticated user has left a reaction on the subject. *)
let viewer_has_reacted : (bool, t) Selection.t =
  Field.scalar "viewerHasReacted" "Boolean" Field.(non_null named) Jsont.bool
