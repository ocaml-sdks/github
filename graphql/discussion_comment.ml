(** The object type [DiscussionComment].

A comment on a discussion. *)

open Graphql_select

type t = Types.discussion_comment

(** The actor who authored the comment. *)
let author (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "Actor" Field.named sel

(** Author's association with the subject of the comment. *)
let author_association : (Types.comment_author_association, t) Selection.t =
  Field.scalar "authorAssociation" "CommentAuthorAssociation"
    Field.(non_null named)
    Comment_author_association.jsont

(** The body as Markdown. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The body rendered to text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Check if this comment was created via an email reply. *)
let created_via_email : (bool, t) Selection.t =
  Field.scalar "createdViaEmail" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The time when this replied-to comment was deleted *)
let deleted_at : (Ptime.t option, t) Selection.t =
  Field.scalar "deletedAt" "DateTime" Field.named Scalar.date_time

(** The discussion this comment was created in *)
let discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "discussion" "Discussion" Field.named sel

(** The actor who edited the comment. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** The Node ID of the DiscussionComment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

(** Has this comment been chosen as the answer of its discussion? *)
let is_answer : (bool, t) Selection.t =
  Field.scalar "isAnswer" "Boolean" Field.(non_null named) Jsont.bool

(** Returns whether or not a comment has been minimized. *)
let is_minimized : (bool, t) Selection.t =
  Field.scalar "isMinimized" "Boolean" Field.(non_null named) Jsont.bool

(** The moment the editor made the last edit *)
let last_edited_at : (Ptime.t option, t) Selection.t =
  Field.scalar "lastEditedAt" "DateTime" Field.named Scalar.date_time

(** Returns why the comment was minimized. One of [abuse], [off-topic], [outdated], [resolved], [duplicate], [spam], and [low-quality]. Note that the case and formatting of these values differs from the inputs to the [MinimizeComment] mutation. *)
let minimized_reason : (string option, t) Selection.t =
  Field.scalar "minimizedReason" "String" Field.named Jsont.string

(** Identifies when the comment was published at. *)
let published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.named Scalar.date_time

(** A list of reactions grouped by content left on the subject. *)
let reaction_groups (sel : ('a, Types.reaction_group) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "reactionGroups" "ReactionGroup" Field.(list (non_null named)) sel

(** A list of Reactions left on the Issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions ?after ?before ?first ?last ?content ?order_by
    (sel : ('a, Types.reaction_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactions" "ReactionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "content" "ReactionContent" Reaction_content.jsont content;
        Field.opt "orderBy" "ReactionOrder" Input.jsont
          (order_by : Types.reaction_order option);
      ]
    sel

(** The threaded replies to this comment.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let replies ?after ?before ?first ?last
    (sel : ('a, Types.discussion_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "replies" "DiscussionCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The discussion comment this comment is a reply to *)
let reply_to (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "replyTo" "DiscussionComment" Field.named sel

(** The path for this discussion comment. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Number of upvotes that this subject has received. *)
let upvote_count : (int, t) Selection.t =
  Field.scalar "upvoteCount" "Int" Field.(non_null named) Scalar.small_int

(** The URL for this discussion comment. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** A list of edits to this content.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let user_content_edits ?after ?before ?first ?last
    (sel : ('a, Types.user_content_edit_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "userContentEdits" "UserContentEditConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Check if the current viewer can delete this object. *)
let viewer_can_delete : (bool, t) Selection.t =
  Field.scalar "viewerCanDelete" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current user mark this comment as an answer? *)
let viewer_can_mark_as_answer : (bool, t) Selection.t =
  Field.scalar "viewerCanMarkAsAnswer" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Check if the current viewer can minimize this object. *)
let viewer_can_minimize : (bool, t) Selection.t =
  Field.scalar "viewerCanMinimize" "Boolean" Field.(non_null named) Jsont.bool

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** Can the current user unmark this comment as an answer? *)
let viewer_can_unmark_as_answer : (bool, t) Selection.t =
  Field.scalar "viewerCanUnmarkAsAnswer" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Check if the current viewer can unminimize this object. *)
let viewer_can_unminimize : (bool, t) Selection.t =
  Field.scalar "viewerCanUnminimize" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the current user can add or remove an upvote on this subject. *)
let viewer_can_upvote : (bool, t) Selection.t =
  Field.scalar "viewerCanUpvote" "Boolean" Field.(non_null named) Jsont.bool

(** Reasons why the current viewer can not update this comment. *)
let viewer_cannot_update_reasons :
    (Types.comment_cannot_update_reason list, t) Selection.t =
  Field.scalar "viewerCannotUpdateReasons" "CommentCannotUpdateReason"
    Field.(non_null (list (non_null named)))
    Comment_cannot_update_reason.jsont

(** Did the viewer author this comment. *)
let viewer_did_author : (bool, t) Selection.t =
  Field.scalar "viewerDidAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the current user has already upvoted this subject. *)
let viewer_has_upvoted : (bool, t) Selection.t =
  Field.scalar "viewerHasUpvoted" "Boolean" Field.(non_null named) Jsont.bool

(** [reactions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions_paged ?after ?first ?content ?order_by
    (sel : ('a, Types.reaction) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"DiscussionComment"
    (fun after ->
      reactions ?after ?first ?content ?order_by (Connection.page sel))
    after

(** [replies] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let replies_paged ?after ?first
    (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DiscussionComment"
    (fun after -> replies ?after ?first (Connection.page sel))
    after

(** [user_content_edits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_content_edits_paged ?after ?first
    (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DiscussionComment"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [DiscussionComment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DiscussionComment" sel ids
