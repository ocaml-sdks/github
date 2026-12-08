(** The interface [Lockable].

An object that can be locked. *)

open Graphql_select

type t = Types.lockable

(** Reason that the conversation was locked. *)
let active_lock_reason : (Types.lock_reason option, t) Selection.t =
  Field.scalar "activeLockReason" "LockReason" Field.named Lock_reason.jsont

(** [true] if the object is locked *)
let locked : (bool, t) Selection.t =
  Field.scalar "locked" "Boolean" Field.(non_null named) Jsont.bool

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel
