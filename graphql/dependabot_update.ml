(** The object type [DependabotUpdate].

A Dependabot Update for a dependency in a repository *)

open Graphql_select

type t = Types.dependabot_update

(** The error from a dependency update *)
let error (sel : ('a, Types.dependabot_update_error) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "error" "DependabotUpdateError" Field.named sel

(** The associated pull request *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named sel

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel
