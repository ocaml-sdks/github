(** The object type [ReviewRequest].

A request for a user to review a pull request. *)

open Graphql_select

type t = Types.review_request

(** Whether this request was created for a code owner *)
let as_code_owner : (bool, t) Selection.t =
  Field.scalar "asCodeOwner" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Node ID of the ReviewRequest object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the pull request associated with this review request. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The reviewer that is requested. *)
let requested_reviewer (sel : ('a, Types.requested_reviewer) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "requestedReviewer" "RequestedReviewer" Field.named sel
