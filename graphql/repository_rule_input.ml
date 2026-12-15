(** The input object [RepositoryRuleInput].

Specifies the attributes for a new or updated rule. *)

open Graphql_select

type t = Types.repository_rule_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~type_ () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: Optional ID of this rule when updating}
 {- [type_]: The type of rule to create.}
 {- [parameters]: The parameters for the rule.}} *)
let make ?id ~type_ ?parameters () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.field "type" Repository_rule_type.jsont type_;
      Input.opt "parameters" Input.jsont
        (parameters : Types.rule_parameters_input option);
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_parameters t] is [t] with the field [parameters] set to [null], whatever [make] gave it. This is not the same as leaving [~parameters] out of [make]: see {!make}. *)
let clear_parameters (t : t) : t = Input.clear "parameters" t
