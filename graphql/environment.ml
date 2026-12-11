(** The object type [Environment].

An environment. *)

open Graphql_select

type t = Types.environment

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the Environment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Indicates whether or not this environment is currently pinned to the repository *)
let is_pinned : (bool option, t) Selection.t =
  Field.scalar "isPinned" "Boolean" Field.named Jsont.bool

(** The latest completed deployment with status success, failure, or error if it exists *)
let latest_completed_deployment (sel : ('a, Types.deployment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestCompletedDeployment" "Deployment" Field.named sel

(** The name of the environment *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The position of the environment if it is pinned, null if it is not pinned *)
let pinned_position : (int option, t) Selection.t =
  Field.scalar "pinnedPosition" "Int" Field.named Scalar.small_int

(** The protection rules defined for this environment

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let protection_rules ?after ?before ?first ?last
    (sel : ('a, Types.deployment_protection_rule_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "protectionRules" "DeploymentProtectionRuleConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [protection_rules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let protection_rules_paged ?after ?first
    (sel : ('a, Types.deployment_protection_rule) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Environment"
    (fun after -> protection_rules ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Environment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Environment" sel ids
