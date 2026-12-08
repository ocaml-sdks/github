(** The object type [ProjectV2SingleSelectFieldOption].

Single select field option for a configuration for a project. *)

open Graphql_select

type t = Types.project_v2_single_select_field_option

(** The option's display color. *)
let color : (Types.project_v2_single_select_field_option_color, t) Selection.t =
  Field.scalar "color" "ProjectV2SingleSelectFieldOptionColor"
    Field.(non_null named)
    Project_v2_single_select_field_option_color.jsont

(** The option's plain-text description. *)
let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

(** The option's description, possibly containing HTML. *)
let description_html : (string, t) Selection.t =
  Field.scalar "descriptionHTML" "String" Field.(non_null named) Jsont.string

(** The option's ID. *)
let id : (string, t) Selection.t =
  Field.scalar "id" "String" Field.(non_null named) Jsont.string

(** The option's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The option's html name. *)
let name_html : (string, t) Selection.t =
  Field.scalar "nameHTML" "String" Field.(non_null named) Jsont.string
