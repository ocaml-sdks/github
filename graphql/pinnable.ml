(** The interface [Pinnable].

Entities that can be pinned. *)

open Graphql_select

type t = Types.pinnable

(** Indicates whether or not this entity is currently pinned. *)
let is_pinned : (bool option, t) Selection.t =
  Field.scalar "isPinned" "Boolean" Field.named Jsont.bool

(** Identifies the date and time when this entity was pinned. *)
let pinned_at : (Ptime.t option, t) Selection.t =
  Field.scalar "pinnedAt" "DateTime" Field.named Scalar.date_time

(** The user who pinned this entity. *)
let pinned_by (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "pinnedBy" "User" Field.named sel

(** Check if the current viewer can pin this entity. *)
let viewer_can_pin : (bool, t) Selection.t =
  Field.scalar "viewerCanPin" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can unpin this entity. *)
let viewer_can_unpin : (bool, t) Selection.t =
  Field.scalar "viewerCanUnpin" "Boolean" Field.(non_null named) Jsont.bool

(** [on_issue_comment sel] is [sel] on the objects of type [IssueComment], and [None] on the others. *)
let on_issue_comment (sel : ('a, Types.issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "IssueComment" [ "IssueComment" ] sel
