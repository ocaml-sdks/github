(** The object type [DraftIssue].

A draft issue within a project. *)

open Graphql_select

type t = Types.draft_issue

(** A list of users to assigned to this draft issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let assignees ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "assignees" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The body of the draft issue. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body of the draft issue rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The body of the draft issue rendered to text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created this draft issue. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

(** The Node ID of the DraftIssue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** List of items linked with the draft issue (currently draft issue can be linked to only one item).

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let project_v2_items ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "projectV2Items" "ProjectV2ItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Projects that link to this draft issue (currently draft issue can be linked to only one project).

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let projects_v2 ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The title of the draft issue *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [assignees] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assignees_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DraftIssue"
    (fun after -> assignees ?after ?first (Connection.page sel))
    after

(** [project_v2_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let project_v2_items_paged ?after ?first
    (sel : ('a, Types.project_v2_item) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"DraftIssue"
    (fun after -> project_v2_items ?after ?first (Connection.page sel))
    after

(** [projects_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let projects_v2_paged ?after ?first (sel : ('a, Types.project_v2) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DraftIssue"
    (fun after -> projects_v2 ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [DraftIssue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DraftIssue" sel ids
