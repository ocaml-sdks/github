(** The object type [GistComment].

Represents a comment on an Gist. *)

open Graphql_select

type t = Types.gist_comment

(** The actor who authored the comment. *)
let author (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "Actor" Field.named sel

(** Author's association with the gist. *)
let author_association : (Types.comment_author_association, t) Selection.t =
  Field.scalar "authorAssociation" "CommentAuthorAssociation"
    Field.(non_null named)
    Comment_author_association.jsont

(** Identifies the comment body. *)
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

(** The actor who edited the comment. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** The associated gist. *)
let gist (sel : ('a, Types.gist) Selection.t) : ('a, t) Selection.t =
  Field.obj "gist" "Gist" Field.(non_null named) sel

(** The Node ID of the GistComment object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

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

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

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

(** [user_content_edits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_content_edits_paged ?after ?first
    (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"GistComment"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [GistComment] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"GistComment" sel ids
