(** The input object [ProjectV2ViewConfigurationInput].

Configuration for a ProjectV2 view. *)

open Graphql_select

type t = Types.project_v2_view_configuration_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_visible_field_ids]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [visible_field_ids]: The ordered IDs of the fields visible in the view.}} *)
let make ?visible_field_ids () : t =
  Input.make
    [ Input.opt "visibleFieldIds" (Jsont.list Id.jsont) visible_field_ids ]

(** [clear_visible_field_ids t] is [t] with the field [visibleFieldIds] set to [null], whatever [make] gave it. This is not the same as leaving [~visible_field_ids] out of [make]: see {!make}. *)
let clear_visible_field_ids (t : t) : t = Input.clear "visibleFieldIds" t
