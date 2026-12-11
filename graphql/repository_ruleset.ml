(** The object type [RepositoryRuleset].

A repository ruleset. *)

open Graphql_select

type t = Types.repository_ruleset

(** The actors that can bypass this ruleset

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let bypass_actors ?after ?before ?first ?last
    (sel : ('a, Types.repository_ruleset_bypass_actor_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "bypassActors" "RepositoryRulesetBypassActorConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The set of conditions that must evaluate to true for this ruleset to apply *)
let conditions (sel : ('a, Types.repository_rule_conditions) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "conditions" "RepositoryRuleConditions" Field.(non_null named) sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The enforcement level of this ruleset *)
let enforcement : (Types.rule_enforcement, t) Selection.t =
  Field.scalar "enforcement" "RuleEnforcement"
    Field.(non_null named)
    Rule_enforcement.jsont

(** The Node ID of the RepositoryRuleset object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Name of the ruleset. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** List of rules.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [type_]: The type of rule.}} *)
let rules ?after ?before ?first ?last ?type_
    (sel : ('a, Types.repository_rule_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "rules" "RepositoryRuleConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "type" "RepositoryRuleType" Repository_rule_type.jsont type_;
      ]
    sel

(** Source of ruleset. *)
let source (sel : ('a, Types.rule_source) Selection.t) : ('a, t) Selection.t =
  Field.obj "source" "RuleSource" Field.(non_null named) sel

(** Target of the ruleset. *)
let target : (Types.repository_ruleset_target option, t) Selection.t =
  Field.scalar "target" "RepositoryRulesetTarget" Field.named
    Repository_ruleset_target.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [bypass_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let bypass_actors_paged ?after ?first
    (sel : ('a, Types.repository_ruleset_bypass_actor) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"RepositoryRuleset"
    (fun after ->
      Connection.or_empty (bypass_actors ?after ?first (Connection.page sel)))
    after

(** [rules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [type_]: The type of rule.}} *)
let rules_paged ?after ?first ?type_
    (sel : ('a, Types.repository_rule) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"RepositoryRuleset"
    (fun after ->
      Connection.or_empty (rules ?after ?first ?type_ (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [RepositoryRuleset] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RepositoryRuleset" sel ids
