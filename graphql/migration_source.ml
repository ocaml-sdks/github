(** The object type [MigrationSource].

A GitHub Enterprise Importer (GEI) migration source. *)

open Graphql_select

type t = Types.migration_source

(** The Node ID of the MigrationSource object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The migration source name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The migration source type. *)
let type_ : (Types.migration_source_type, t) Selection.t =
  Field.scalar "type" "MigrationSourceType"
    Field.(non_null named)
    Migration_source_type.jsont

(** The migration source URL, for example [https://github.com] or [https://monalisa.ghe.com]. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [MigrationSource] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MigrationSource" sel ids
