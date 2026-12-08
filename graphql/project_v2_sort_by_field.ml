(** The object type [ProjectV2SortByField].

Represents a sort by field and direction. *)

open Graphql_select

type t = Types.project_v2_sort_by_field

(** The direction of the sorting. Possible values are ASC and DESC. *)
let direction : (Types.order_direction, t) Selection.t =
  Field.scalar "direction" "OrderDirection"
    Field.(non_null named)
    Order_direction.jsont

(** The field by which items are sorted. *)
let field (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.(non_null named) sel
