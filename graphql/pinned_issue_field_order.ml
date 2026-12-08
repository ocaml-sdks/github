(** The input object [PinnedIssueFieldOrder].

Ordering options for pinned issue field connections. *)

open Graphql_select

type t = Types.pinned_issue_field_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order pinned issue fields by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Pinned_issue_field_order_field.jsont field;
      Input.field "direction" Order_direction.jsont direction;
    ]
