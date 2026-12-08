(** The input object [RepositoryRuleInput].

Specifies the attributes for a new or updated rule. *)

open Graphql_select

type t = Types.repository_rule_input

(** [make ()] is the input object with the fields given.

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

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_parameters t] is [t] with [parameters] set to [null]. *)
let clear_parameters (t : t) : t = Input.clear "parameters" t
