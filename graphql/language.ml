(** The object type [Language].

Represents a given language found in repositories. *)

open Graphql_select

type t = Types.language

(** The color defined for the current language. *)
let color : (string option, t) Selection.t =
  Field.scalar "color" "String" Field.named Jsont.string

(** The Node ID of the Language object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the current language. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [Language] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Language" sel ids
