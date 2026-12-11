(** The union [ProjectV2FieldConfiguration].

Configurations for project fields. *)

open Graphql_select

type t = Types.project_v2_field_configuration

(** [on_project_v2_field sel] is [sel] on the objects of type [ProjectV2Field], and [None] on the others. *)
let on_project_v2_field (sel : ('a, Types.project_v2_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Field" [ "ProjectV2Field" ] sel

(** [on_project_v2_iteration_field sel] is [sel] on the objects of type [ProjectV2IterationField], and [None] on the others. *)
let on_project_v2_iteration_field
    (sel : ('a, Types.project_v2_iteration_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2IterationField" [ "ProjectV2IterationField" ] sel

(** [on_project_v2_multi_select_field sel] is [sel] on the objects of type [ProjectV2MultiSelectField], and [None] on the others. *)
let on_project_v2_multi_select_field
    (sel : ('a, Types.project_v2_multi_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2MultiSelectField" [ "ProjectV2MultiSelectField" ] sel

(** [on_project_v2_single_select_field sel] is [sel] on the objects of type [ProjectV2SingleSelectField], and [None] on the others. *)
let on_project_v2_single_select_field
    (sel : ('a, Types.project_v2_single_select_field) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2SingleSelectField" [ "ProjectV2SingleSelectField" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "ProjectV2Field";
      "ProjectV2IterationField";
      "ProjectV2MultiSelectField";
      "ProjectV2SingleSelectField";
    ]
    sel

(** [on_project_v2_field_common sel] is [sel] on the objects that implement [ProjectV2FieldCommon], and [None] on the others. *)
let on_project_v2_field_common
    (sel : ('a, Types.project_v2_field_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2FieldCommon"
    [
      "ProjectV2Field";
      "ProjectV2IterationField";
      "ProjectV2MultiSelectField";
      "ProjectV2SingleSelectField";
    ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(project_v2_field : ('a, Types.project_v2_field) Selection.t option)
    ?(project_v2_iteration_field :
       ('a, Types.project_v2_iteration_field) Selection.t option)
    ?(project_v2_multi_select_field :
       ('a, Types.project_v2_multi_select_field) Selection.t option)
    ?(project_v2_single_select_field :
       ('a, Types.project_v2_single_select_field) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "ProjectV2Field" [ "ProjectV2Field" ])
        project_v2_field;
      Option.map
        (Field.case "ProjectV2IterationField" [ "ProjectV2IterationField" ])
        project_v2_iteration_field;
      Option.map
        (Field.case "ProjectV2MultiSelectField" [ "ProjectV2MultiSelectField" ])
        project_v2_multi_select_field;
      Option.map
        (Field.case "ProjectV2SingleSelectField"
           [ "ProjectV2SingleSelectField" ])
        project_v2_single_select_field;
    ]
