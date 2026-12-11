(** The object type [Discussion].

A discussion in a repository. *)

open Graphql_select

type t = Types.discussion

(** Reason that the conversation was locked. *)
let active_lock_reason : (Types.lock_reason option, t) Selection.t =
  Field.scalar "activeLockReason" "LockReason" Field.named Lock_reason.jsont

(** The comment chosen as this discussion's answer, if any. *)
let answer (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "answer" "DiscussionComment" Field.named sel

(** The time when a user chose this discussion's answer, if answered. *)
let answer_chosen_at : (Ptime.t option, t) Selection.t =
  Field.scalar "answerChosenAt" "DateTime" Field.named Scalar.date_time

(** The user who chose this discussion's answer, if answered. *)
let answer_chosen_by (sel : ('a, Types.actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "answerChosenBy" "Actor" Field.named sel

(** The actor who authored the discussion. *)
let author (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "Actor" Field.named sel

(** Author's association with the subject of the comment. *)
let author_association : (Types.comment_author_association, t) Selection.t =
  Field.scalar "authorAssociation" "CommentAuthorAssociation"
    Field.(non_null named)
    Comment_author_association.jsont

(** The main text of the discussion post. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The body rendered to text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** The category for this discussion. *)
let category (sel : ('a, Types.discussion_category) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "category" "DiscussionCategory" Field.(non_null named) sel

(** Indicates if the object is closed (definition of closed may depend on type) *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** The replies to the discussion.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let comments ?after ?before ?first ?last
    (sel : ('a, Types.discussion_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "DiscussionCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Check if this comment was created via an email reply. *)
let created_via_email : (bool, t) Selection.t =
  Field.scalar "createdViaEmail" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The actor who edited the comment. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** The Node ID of the Discussion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

(** Only return answered/unanswered discussions *)
let is_answered : (bool option, t) Selection.t =
  Field.scalar "isAnswered" "Boolean" Field.named Jsont.bool

(** A list of labels associated with the object.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let labels ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.label_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "labels" "LabelConnection" Field.named
    ~args:
      [
        Field.opt "orderBy" "LabelOrder" Input.jsont
          (order_by : Types.label_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The moment the editor made the last edit *)
let last_edited_at : (Ptime.t option, t) Selection.t =
  Field.scalar "lastEditedAt" "DateTime" Field.named Scalar.date_time

(** [true] if the object is locked *)
let locked : (bool, t) Selection.t =
  Field.scalar "locked" "Boolean" Field.(non_null named) Jsont.bool

(** The number identifying this discussion within the repository. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The poll associated with this discussion, if one exists. *)
let poll (sel : ('a, Types.discussion_poll) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "poll" "DiscussionPoll" Field.named sel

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

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The path for this discussion. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the reason for the discussion's state. *)
let state_reason : (Types.discussion_state_reason option, t) Selection.t =
  Field.scalar "stateReason" "DiscussionStateReason" Field.named
    Discussion_state_reason.jsont

(** The title of this discussion. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Number of upvotes that this subject has received. *)
let upvote_count : (int, t) Selection.t =
  Field.scalar "upvoteCount" "Int" Field.(non_null named) Scalar.small_int

(** The URL for this discussion. *)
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

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can delete this object. *)
let viewer_can_delete : (bool, t) Selection.t =
  Field.scalar "viewerCanDelete" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the viewer can edit labels for this object. *)
let viewer_can_label : (bool, t) Selection.t =
  Field.scalar "viewerCanLabel" "Boolean" Field.(non_null named) Jsont.bool

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the viewer is able to change their subscription status for the repository. *)
let viewer_can_subscribe : (bool, t) Selection.t =
  Field.scalar "viewerCanSubscribe" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the current user can add or remove an upvote on this subject. *)
let viewer_can_upvote : (bool, t) Selection.t =
  Field.scalar "viewerCanUpvote" "Boolean" Field.(non_null named) Jsont.bool

(** Did the viewer author this comment. *)
let viewer_did_author : (bool, t) Selection.t =
  Field.scalar "viewerDidAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the current user has already upvoted this subject. *)
let viewer_has_upvoted : (bool, t) Selection.t =
  Field.scalar "viewerHasUpvoted" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
let viewer_subscription : (Types.subscription_state option, t) Selection.t =
  Field.scalar "viewerSubscription" "SubscriptionState" Field.named
    Subscription_state.jsont

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?after ?first
    (sel : ('a, Types.discussion_comment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Discussion"
    (fun after -> comments ?after ?first (Connection.page sel))
    after

(** [labels] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let labels_paged ?order_by ?after ?first (sel : ('a, Types.label) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Discussion"
    (fun after ->
      Connection.or_empty (labels ?order_by ?after ?first (Connection.page sel)))
    after

(** [reactions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions_paged ?after ?first ?content ?order_by
    (sel : ('a, Types.reaction) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Discussion"
    (fun after ->
      reactions ?after ?first ?content ?order_by (Connection.page sel))
    after

(** [user_content_edits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_content_edits_paged ?after ?first
    (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Discussion"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [Discussion] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Discussion" sel ids
