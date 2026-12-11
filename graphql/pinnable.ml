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

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "IssueComment" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "IssueComment" ] sel

(** [on_minimizable sel] is [sel] on the objects that implement [Minimizable], and [None] on the others. *)
let on_minimizable (sel : ('a, Types.minimizable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Minimizable" [ "IssueComment" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "IssueComment" ] sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable" [ "IssueComment" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode" [ "IssueComment" ] sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "IssueComment" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "IssueComment" ] sel
