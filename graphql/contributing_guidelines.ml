(** The object type [ContributingGuidelines].

The Contributing Guidelines for a repository. *)

open Graphql_select

type t = Types.contributing_guidelines

(** The body of the Contributing Guidelines. *)
let body : (string option, t) Selection.t =
  Field.scalar "body" "String" Field.named Jsont.string

(** The HTTP path for the Contributing Guidelines. *)
let resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for the Contributing Guidelines. *)
let url : (Types.uri option, t) Selection.t =
  Field.scalar "url" "URI" Field.named Uri.jsont
