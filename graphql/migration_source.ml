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
