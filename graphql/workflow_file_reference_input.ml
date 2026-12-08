(** The input object [WorkflowFileReferenceInput].

A workflow that must run for this rule to pass *)

open Graphql_select

type t = Types.workflow_file_reference_input

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: The path to the workflow file}
 {- [ref]: The ref (branch or tag) of the workflow file to use}
 {- [repository_id]: The ID of the repository where the workflow is defined}
 {- [sha]: The commit SHA of the workflow file to use}} *)
let make ~path ?ref ~repository_id ?sha () : t =
  Input.make
    [
      Input.field "path" Jsont.string path;
      Input.opt "ref" Jsont.string ref;
      Input.field "repositoryId" Scalar.int repository_id;
      Input.opt "sha" Jsont.string sha;
    ]

(** [clear_ref t] is [t] with [ref] set to [null]. *)
let clear_ref (t : t) : t = Input.clear "ref" t

(** [clear_sha t] is [t] with [sha] set to [null]. *)
let clear_sha (t : t) : t = Input.clear "sha" t
