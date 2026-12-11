(** The object type [CodeOfConduct].

The Code of Conduct for a repository *)

open Graphql_select

type t = Types.code_of_conduct

(** The body of the Code of Conduct *)
let body : (string option, t) Selection.t =
  Field.scalar "body" "String" Field.named Jsont.string

(** The Node ID of the CodeOfConduct object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The key for the Code of Conduct *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The formal name of the Code of Conduct *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this Code of Conduct *)
let resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for this Code of Conduct *)
let url : (Types.uri option, t) Selection.t =
  Field.scalar "url" "URI" Field.named Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [CodeOfConduct] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"CodeOfConduct" sel ids
