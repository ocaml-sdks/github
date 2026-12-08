(** The object type [WorkflowFileReference].

A workflow that must run for this rule to pass *)

open Graphql_select

type t = Types.workflow_file_reference

(** The path to the workflow file *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The ref (branch or tag) of the workflow file to use *)
let ref : (string option, t) Selection.t =
  Field.scalar "ref" "String" Field.named Jsont.string

(** The ID of the repository where the workflow is defined *)
let repository_id : (int64, t) Selection.t =
  Field.scalar "repositoryId" "Int" Field.(non_null named) Scalar.int

(** The commit SHA of the workflow file to use *)
let sha : (string option, t) Selection.t =
  Field.scalar "sha" "String" Field.named Jsont.string
