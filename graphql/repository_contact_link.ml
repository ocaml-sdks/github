(** The object type [RepositoryContactLink].

A repository contact link. *)

open Graphql_select

type t = Types.repository_contact_link

(** The contact link purpose. *)
let about : (string, t) Selection.t =
  Field.scalar "about" "String" Field.(non_null named) Jsont.string

(** The contact link name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The contact link URL. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
