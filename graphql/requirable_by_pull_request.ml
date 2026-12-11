(** The interface [RequirableByPullRequest].

Represents a type that can be required by a pull request for merging. *)

open Graphql_select

type t = Types.requirable_by_pull_request

(** Whether this is required to pass before merging for a specific pull request.

{ul
 {- [pull_request_id]: The id of the pull request this is required for}
 {- [pull_request_number]: The number of the pull request this is required for}} *)
let is_required ?pull_request_id ?pull_request_number () : (bool, t) Selection.t
    =
  Field.scalar "isRequired" "Boolean"
    Field.(non_null named)
    ~args:
      [
        Field.opt "pullRequestId" "ID" Id.jsont pull_request_id;
        Field.opt "pullRequestNumber" "Int" Scalar.small_int pull_request_number;
      ]
    Jsont.bool

(** [on_check_run sel] is [sel] on the objects of type [CheckRun], and [None] on the others. *)
let on_check_run (sel : ('a, Types.check_run) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "CheckRun" [ "CheckRun" ] sel

(** [on_status_context sel] is [sel] on the objects of type [StatusContext], and [None] on the others. *)
let on_status_context (sel : ('a, Types.status_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "StatusContext" [ "StatusContext" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "CheckRun"; "StatusContext" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "CheckRun" ] sel
