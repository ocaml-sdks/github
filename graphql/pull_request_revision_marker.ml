(** The object type [PullRequestRevisionMarker].

Represents the latest point in the pull request timeline for which the viewer has seen the pull request's commits. *)

open Graphql_select

type t = Types.pull_request_revision_marker

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The last commit the viewer has seen. *)
let last_seen_commit (sel : ('a, Types.commit) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "lastSeenCommit" "Commit" Field.(non_null named) sel

(** The pull request to which the marker belongs. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel
