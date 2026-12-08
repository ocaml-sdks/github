(** The object type [CheckAnnotation].

A single check annotation. *)

open Graphql_select

type t = Types.check_annotation

(** The annotation's severity level. *)
let annotation_level : (Types.check_annotation_level option, t) Selection.t =
  Field.scalar "annotationLevel" "CheckAnnotationLevel" Field.named
    Check_annotation_level.jsont

(** The path to the file that this annotation was made on. *)
let blob_url : (Types.uri, t) Selection.t =
  Field.scalar "blobUrl" "URI" Field.(non_null named) Uri.jsont

include (
  struct
    let database_id : (int64 option, t) Selection.t =
      Field.scalar "databaseId" "Int" Field.named Scalar.int
  end :
    sig
      val database_id : (int64 option, t) Selection.t
      [@@ocaml.deprecated
        "`databaseId` will be removed because it does not support 64-bit \
         signed integer identifiers. Use `fullDatabaseId` instead. Removal on \
         2027-01-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The position of this annotation. *)
let location (sel : ('a, Types.check_annotation_span) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "location" "CheckAnnotationSpan" Field.(non_null named) sel

(** The annotation's message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** The path that this annotation was made on. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** Additional information about the annotation. *)
let raw_details : (string option, t) Selection.t =
  Field.scalar "rawDetails" "String" Field.named Jsont.string

(** The annotation's title *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string
