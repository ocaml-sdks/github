(** The object type [PullRequestCommit].

Represents a Git commit part of a pull request. *)

open Graphql_select

type t = Types.pull_request_commit

(** The Git commit object *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a, t) Selection.t =
  Field.obj "commit" "Commit" Field.(non_null named) sel

(** The Node ID of the PullRequestCommit object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The pull request this commit belongs to *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The HTTP path for this pull request commit *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this pull request commit *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [PullRequestCommit] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestCommit" sel ids
