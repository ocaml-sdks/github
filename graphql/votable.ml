(** The interface [Votable].

A subject that may be upvoted. *)

open Graphql_select

type t = Types.votable

(** Number of upvotes that this subject has received. *)
let upvote_count : (int, t) Selection.t =
  Field.scalar "upvoteCount" "Int" Field.(non_null named) Scalar.small_int

(** Whether or not the current user can add or remove an upvote on this subject. *)
let viewer_can_upvote : (bool, t) Selection.t =
  Field.scalar "viewerCanUpvote" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the current user has already upvoted this subject. *)
let viewer_has_upvoted : (bool, t) Selection.t =
  Field.scalar "viewerHasUpvoted" "Boolean" Field.(non_null named) Jsont.bool

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_discussion_comment sel] is [sel] on the objects of type [DiscussionComment], and [None] on the others. *)
let on_discussion_comment (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DiscussionComment" [ "DiscussionComment" ] sel
