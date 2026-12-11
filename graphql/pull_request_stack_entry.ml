(** The object type [PullRequestStackEntry].

A member of a PullRequestStack *)

open Graphql_select

type t = Types.pull_request_stack_entry

(** The Node ID of the PullRequestStackEntry object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** This entry's position in the stack, where 1 is the closest to the base branch, 2 is stacked on top of 1, etc. *)
let position : (int, t) Selection.t =
  Field.scalar "position" "Int" Field.(non_null named) Scalar.small_int

(** The pull request that occupies this position in the stack *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** The stack that this entry is a part of *)
let stack (sel : ('a, Types.pull_request_stack) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "stack" "PullRequestStack" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [PullRequestStackEntry] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestStackEntry" sel ids
