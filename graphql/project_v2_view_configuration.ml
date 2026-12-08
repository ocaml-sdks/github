(** The object type [ProjectV2ViewConfiguration].

Configuration for a ProjectV2 view. *)

open Graphql_select

type t = Types.project_v2_view_configuration

(** The fields visible in the view, in configured order.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let visible_fields ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_field_configuration_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "visibleFields" "ProjectV2FieldConfigurationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel
