(** The object type [DiscussionPoll].

A poll for a discussion. *)

open Graphql_select

type t = Types.discussion_poll

(** The discussion that this poll belongs to. *)
let discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "discussion" "Discussion" Field.named sel

(** The Node ID of the DiscussionPoll object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The options for this poll.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: How to order the options for the discussion poll.}} *)
let options ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.discussion_poll_option_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "options" "DiscussionPollOptionConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "DiscussionPollOptionOrder" Input.jsont
          (order_by : Types.discussion_poll_option_order option);
      ]
    sel

(** The question that is being asked by this poll. *)
let question : (string, t) Selection.t =
  Field.scalar "question" "String" Field.(non_null named) Jsont.string

(** The total number of votes that have been cast for this poll. *)
let total_vote_count : (int, t) Selection.t =
  Field.scalar "totalVoteCount" "Int" Field.(non_null named) Scalar.small_int

(** Indicates if the viewer has permission to vote in this poll. *)
let viewer_can_vote : (bool, t) Selection.t =
  Field.scalar "viewerCanVote" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the viewer has voted for any option in this poll. *)
let viewer_has_voted : (bool, t) Selection.t =
  Field.scalar "viewerHasVoted" "Boolean" Field.(non_null named) Jsont.bool

(** [options] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: How to order the options for the discussion poll.}} *)
let options_paged ?after ?first ?order_by
    (sel : ('a, Types.discussion_poll_option) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DiscussionPoll"
    (fun after ->
      Connection.or_empty
        (options ?after ?first ?order_by (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [DiscussionPoll] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DiscussionPoll" sel ids
