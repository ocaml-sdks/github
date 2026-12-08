(** The object type [TeamRepositoryEdge].

Represents a team repository. *)

open Graphql_select

type t = Types.team_repository_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

let node (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Repository" Field.(non_null named) sel

(** The permission level the team has on the repository *)
let permission : (Types.repository_permission, t) Selection.t =
  Field.scalar "permission" "RepositoryPermission"
    Field.(non_null named)
    Repository_permission.jsont
