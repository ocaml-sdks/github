(** The object type [CreatedIssueContribution].

Represents the contribution a user made on GitHub by opening an issue. *)

open Graphql_select

type t = Types.created_issue_contribution

(** Whether this contribution is associated with a record you do not have access to. For example, your own 'first issue' contribution may have been made on a repository you can no longer access. *)
let is_restricted : (bool, t) Selection.t =
  Field.scalar "isRestricted" "Boolean" Field.(non_null named) Jsont.bool

(** The issue that was opened. *)
let issue (sel : ('a, Types.issue) Selection.t) : ('a, t) Selection.t =
  Field.obj "issue" "Issue" Field.(non_null named) sel

(** When this contribution was made. *)
let occurred_at : (Ptime.t, t) Selection.t =
  Field.scalar "occurredAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP path for this contribution. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this contribution. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The user who made this contribution. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel
