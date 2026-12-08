(** The object type [RepositoryRule].

A repository rule. *)

open Graphql_select

type t = Types.repository_rule

(** The Node ID of the RepositoryRule object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The parameters for this rule. *)
let parameters (sel : ('a, Types.rule_parameters) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "parameters" "RuleParameters" Field.named sel

(** The repository ruleset associated with this rule configuration *)
let repository_ruleset (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryRuleset" "RepositoryRuleset" Field.named sel

(** The type of rule. *)
let type_ : (Types.repository_rule_type, t) Selection.t =
  Field.scalar "type" "RepositoryRuleType"
    Field.(non_null named)
    Repository_rule_type.jsont
