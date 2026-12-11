(** The object type [DiscussionPollOption].

An option for a discussion poll. *)

open Graphql_select

type t = Types.discussion_poll_option

(** The Node ID of the DiscussionPollOption object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The text for this option. *)
let option : (string, t) Selection.t =
  Field.scalar "option" "String" Field.(non_null named) Jsont.string

(** The discussion poll that this option belongs to. *)
let poll (sel : ('a, Types.discussion_poll) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "poll" "DiscussionPoll" Field.named sel

(** The total number of votes that have been cast for this option. *)
let total_vote_count : (int, t) Selection.t =
  Field.scalar "totalVoteCount" "Int" Field.(non_null named) Scalar.small_int

(** Indicates if the viewer has voted for this option in the poll. *)
let viewer_has_voted : (bool, t) Selection.t =
  Field.scalar "viewerHasVoted" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [DiscussionPollOption] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DiscussionPollOption" sel ids
