(** The interface [Closable].

An object that can be closed *)

open Graphql_select

type t = Types.closable

(** Indicates if the object is closed (definition of closed may depend on type) *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_milestone sel] is [sel] on the objects of type [Milestone], and [None] on the others. *)
let on_milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Milestone" [ "Milestone" ] sel

(** [on_project sel] is [sel] on the objects of type [Project], and [None] on the others. *)
let on_project (sel : ('a, Types.project) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Project" [ "Project" ] sel

(** [on_project_v2 sel] is [sel] on the objects of type [ProjectV2], and [None] on the others. *)
let on_project_v2 (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2" [ "ProjectV2" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel
