(** The input object [WorkflowFileReferenceInput].

A workflow that must run for this rule to pass *)

open Graphql_select

type t = Types.workflow_file_reference_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~path ~repository_id () |> clear_ref]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_ref t] is [t] with the field [ref] set to [null], whatever [make] gave it. This is not the same as leaving [~ref] out of [make]: see {!make}. *)
let clear_ref (t : t) : t = Input.clear "ref" t

(** [clear_sha t] is [t] with the field [sha] set to [null], whatever [make] gave it. This is not the same as leaving [~sha] out of [make]: see {!make}. *)
let clear_sha (t : t) : t = Input.clear "sha" t
