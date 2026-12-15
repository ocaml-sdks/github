(** The input object [CommittableBranch].

A git ref for a commit to be appended to.

The ref must be a branch, i.e. its fully qualified name must start with [refs/heads/] (although the input is not required to be fully qualified).

The Ref may be specified by its global node ID or by the [repositoryNameWithOwner] and [branchName].

{b Examples}

Specify a branch using a global node ID:

{[
{ "id": "MDM6UmVmMTpyZWZzL2hlYWRzL21haW4=" }
]}

Specify a branch using [repositoryNameWithOwner] and [branchName]:

{[
{
  "repositoryNameWithOwner": "github/graphql-client",
  "branchName": "main"
}
]} *)

open Graphql_select

type t = Types.committable_branch

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: The Node ID of the Ref to be updated.}
 {- [repository_name_with_owner]: The nameWithOwner of the repository to commit to.}
 {- [branch_name]: The unqualified name of the branch to append the commit to.}} *)
let make ?id ?repository_name_with_owner ?branch_name () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "repositoryNameWithOwner" Jsont.string
        repository_name_with_owner;
      Input.opt "branchName" Jsont.string branch_name;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_repository_name_with_owner t] is [t] with the field [repositoryNameWithOwner] set to [null], whatever [make] gave it. This is not the same as leaving [~repository_name_with_owner] out of [make]: see {!make}. *)
let clear_repository_name_with_owner (t : t) : t =
  Input.clear "repositoryNameWithOwner" t

(** [clear_branch_name t] is [t] with the field [branchName] set to [null], whatever [make] gave it. This is not the same as leaving [~branch_name] out of [make]: see {!make}. *)
let clear_branch_name (t : t) : t = Input.clear "branchName" t
