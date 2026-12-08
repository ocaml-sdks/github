(** The input object [ProjectV2ViewConfigurationInput].

Configuration for a ProjectV2 view. *)

open Graphql_select

type t = Types.project_v2_view_configuration_input

(** [make ()] is the input object with the fields given.

{ul
 {- [visible_field_ids]: The ordered IDs of the fields visible in the view.}} *)
let make ?visible_field_ids () : t =
  Input.make
    [ Input.opt "visibleFieldIds" (Jsont.list Id.jsont) visible_field_ids ]

(** [clear_visible_field_ids t] is [t] with [visibleFieldIds] set to [null]. *)
let clear_visible_field_ids (t : t) : t = Input.clear "visibleFieldIds" t
