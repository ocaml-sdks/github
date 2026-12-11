(** The object type [PullRequestReviewComment].

A review comment associated with a given repository pull request. *)

open Graphql_select

type t = Types.pull_request_review_comment

(** The actor who authored the comment. *)
let author (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "Actor" Field.named sel

(** Author's association with the subject of the comment. *)
let author_association : (Types.comment_author_association, t) Selection.t =
  Field.scalar "authorAssociation" "CommentAuthorAssociation"
    Field.(non_null named)
    Comment_author_association.jsont

(** The comment body of this review comment. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The comment body of this review comment rendered as plain text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** Identifies the commit associated with the comment. *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a option, t) Selection.t =
  Field.obj "commit" "Commit" Field.named sel

(** The Copilot code review severity of this comment, or null if unavailable. *)
let copilot_code_review_severity :
    (Types.copilot_code_review_severity option, t) Selection.t =
  Field.scalar "copilotCodeReviewSeverity" "CopilotCodeReviewSeverity"
    Field.named Copilot_code_review_severity.jsont

(** Sources reported as contributing to this comment; may be incomplete. *)
let copilot_code_review_sources
    (sel : ('a, Types.copilot_code_review_source) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "copilotCodeReviewSources" "CopilotCodeReviewSource"
    Field.(non_null (list (non_null named)))
    sel

(** Identifies when the comment was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Check if this comment was created via an email reply. *)
let created_via_email : (bool, t) Selection.t =
  Field.scalar "createdViaEmail" "Boolean" Field.(non_null named) Jsont.bool

include (
  struct
    let database_id : (int64 option, t) Selection.t =
      Field.scalar "databaseId" "Int" Field.named Scalar.int
  end :
    sig
      val database_id : (int64 option, t) Selection.t
      [@@ocaml.deprecated
        "`databaseId` will be removed because it does not support 64-bit \
         signed integer identifiers. Use `fullDatabaseId` instead. Removal on \
         2024-07-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** The diff hunk to which the comment applies. *)
let diff_hunk : (string, t) Selection.t =
  Field.scalar "diffHunk" "String" Field.(non_null named) Jsont.string

(** Identifies when the comment was created in a draft state. *)
let drafted_at : (Ptime.t, t) Selection.t =
  Field.scalar "draftedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who edited the comment. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the PullRequestReviewComment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this comment was produced by Copilot code review. *)
let is_copilot_code_review : (bool, t) Selection.t =
  Field.scalar "isCopilotCodeReview" "Boolean" Field.(non_null named) Jsont.bool

(** Returns whether or not a comment has been minimized. *)
let is_minimized : (bool, t) Selection.t =
  Field.scalar "isMinimized" "Boolean" Field.(non_null named) Jsont.bool

(** The moment the editor made the last edit *)
let last_edited_at : (Ptime.t option, t) Selection.t =
  Field.scalar "lastEditedAt" "DateTime" Field.named Scalar.date_time

(** The end line number on the file to which the comment applies *)
let line : (int option, t) Selection.t =
  Field.scalar "line" "Int" Field.named Scalar.small_int

(** Returns why the comment was minimized. One of [abuse], [off-topic], [outdated], [resolved], [duplicate], [spam], and [low-quality]. Note that the case and formatting of these values differs from the inputs to the [MinimizeComment] mutation. *)
let minimized_reason : (string option, t) Selection.t =
  Field.scalar "minimizedReason" "String" Field.named Jsont.string

(** Identifies the original commit associated with the comment. *)
let original_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "originalCommit" "Commit" Field.named sel

(** The end line number on the file to which the comment applied when it was first created *)
let original_line : (int option, t) Selection.t =
  Field.scalar "originalLine" "Int" Field.named Scalar.small_int

include (
  struct
    let original_position : (int, t) Selection.t =
      Field.scalar "originalPosition" "Int"
        Field.(non_null named)
        Scalar.small_int
  end :
    sig
      val original_position : (int, t) Selection.t
      [@@ocaml.deprecated
        "We are phasing out diff-relative positioning for PR comments Removal \
         on 2023-10-01 UTC."]
      (** The original line index in the diff to which the comment applies. *)
    end)

(** The start line number on the file to which the comment applied when it was first created *)
let original_start_line : (int option, t) Selection.t =
  Field.scalar "originalStartLine" "Int" Field.named Scalar.small_int

(** Identifies when the comment body is outdated *)
let outdated : (bool, t) Selection.t =
  Field.scalar "outdated" "Boolean" Field.(non_null named) Jsont.bool

(** The path to which the comment applies. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

include (
  struct
    let position : (int option, t) Selection.t =
      Field.scalar "position" "Int" Field.named Scalar.small_int
  end :
    sig
      val position : (int option, t) Selection.t
      [@@ocaml.deprecated
        "We are phasing out diff-relative positioning for PR comments Use the \
         `line` and `startLine` fields instead, which are file line numbers \
         instead of diff line numbers Removal on 2023-10-01 UTC."]
      (** The line index in the diff to which the comment applies. *)
    end)

(** Identifies when the comment was published at. *)
let published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.named Scalar.date_time

(** The pull request associated with this review comment. *)
let pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.(non_null named) sel

(** The pull request review associated with this review comment. *)
let pull_request_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequestReview" "PullRequestReview" Field.named sel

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

(** The comment this is a reply to. *)
let reply_to (sel : ('a, Types.pull_request_review_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "replyTo" "PullRequestReviewComment" Field.named sel

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path permalink for this review comment. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The start line number on the file to which the comment applies *)
let start_line : (int option, t) Selection.t =
  Field.scalar "startLine" "Int" Field.named Scalar.small_int

(** Identifies the state of the comment. *)
let state : (Types.pull_request_review_comment_state, t) Selection.t =
  Field.scalar "state" "PullRequestReviewCommentState"
    Field.(non_null named)
    Pull_request_review_comment_state.jsont

(** The level at which the comments in the corresponding thread are targeted, can be a diff line or a file *)
let subject_type :
    (Types.pull_request_review_thread_subject_type, t) Selection.t =
  Field.scalar "subjectType" "PullRequestReviewThreadSubjectType"
    Field.(non_null named)
    Pull_request_review_thread_subject_type.jsont

(** Identifies when the comment was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL permalink for this review comment. *)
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

(** Check if the current viewer can minimize this object. *)
let viewer_can_minimize : (bool, t) Selection.t =
  Field.scalar "viewerCanMinimize" "Boolean" Field.(non_null named) Jsont.bool

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can unminimize this object. *)
let viewer_can_unminimize : (bool, t) Selection.t =
  Field.scalar "viewerCanUnminimize" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** Reasons why the current viewer can not update this comment. *)
let viewer_cannot_update_reasons :
    (Types.comment_cannot_update_reason list, t) Selection.t =
  Field.scalar "viewerCannotUpdateReasons" "CommentCannotUpdateReason"
    Field.(non_null (list (non_null named)))
    Comment_cannot_update_reason.jsont

(** Did the viewer author this comment. *)
let viewer_did_author : (bool, t) Selection.t =
  Field.scalar "viewerDidAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** [reactions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions_paged ?after ?first ?content ?order_by
    (sel : ('a, Types.reaction) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequestReviewComment"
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
  Page.field ~typename:"PullRequestReviewComment"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [PullRequestReviewComment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequestReviewComment" sel ids
