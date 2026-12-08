(** The object type [ProjectV2ItemFieldRepositoryValue].

The value of a repository field in a Project item. *)

open Graphql_select

type t = Types.project_v2_item_field_repository_value

(** The field that contains this value. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel

(** The repository for this field. *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel
