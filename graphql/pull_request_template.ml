(** The object type [PullRequestTemplate].

A repository pull request template. *)

open Graphql_select

type t = Types.pull_request_template

(** The body of the template *)
let body : (string option, t) Selection.t =
  Field.scalar "body" "String" Field.named Jsont.string

(** The filename of the template *)
let filename : (string option, t) Selection.t =
  Field.scalar "filename" "String" Field.named Jsont.string

(** The repository the template belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel
