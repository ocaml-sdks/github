(** The object type [RepositoryMigrationEdge].

Represents a repository migration. *)

open Graphql_select

type t = Types.repository_migration_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.repository_migration) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "RepositoryMigration" Field.named sel
