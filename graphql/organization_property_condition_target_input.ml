(** The input object [OrganizationPropertyConditionTargetInput].

Parameters to be used for the organization_property condition *)

open Graphql_select

type t = Types.organization_property_condition_target_input

(** [make ()] is the input object with the fields given.

{ul
 {- [exclude]: Array of organization properties that must not match.}
 {- [include_]: Array of organization properties that must match}} *)
let make ~(exclude : Types.organization_property_target_definition_input list)
    ~(include_ : Types.organization_property_target_definition_input list) () :
    t =
  Input.make
    [
      Input.field "exclude" (Jsont.list Input.jsont) exclude;
      Input.field "include" (Jsont.list Input.jsont) include_;
    ]
