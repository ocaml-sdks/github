(** The input object [ProjectCardImport].

An issue or PR and its owning repository to be used in a project card. *)

open Graphql_select

type t = Types.project_card_import

(** [make ()] is the input object with the fields given.

{ul
 {- [repository]: Repository name with owner (owner/repository).}
 {- [number]: The issue or pull request number.}} *)
let make ~repository ~number () : t =
  Input.make
    [
      Input.field "repository" Jsont.string repository;
      Input.field "number" Scalar.small_int number;
    ]
