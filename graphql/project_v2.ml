(** The object type [ProjectV2].

New projects that manage issues, pull requests and drafts using tables and boards. *)

open Graphql_select

type t = Types.project_v2

(** Returns true if the project is closed. *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who originally created the project. *)
let creator (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "creator" "Actor" Field.named sel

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
         2025-04-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** A field of the project

{ul
 {- [name]: The name of the field}} *)
let field ~name (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "field" "ProjectV2FieldConfiguration" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** List of fields and their constraints in the project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 fields returned from the connection}} *)
let fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_field_configuration_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "fields" "ProjectV2FieldConfigurationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2FieldOrder" Input.jsont
          (order_by : Types.project_v2_field_order option);
      ]
    sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the ProjectV2 object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** List of items in the project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 items returned from the connection}
 {- [archived_states]: Filter items by their archived state. Defaults to only returning items that are not archived.}
 {- [query]: Search query for filtering items}} *)
let items ?after ?before ?first ?last ?order_by ?archived_states ?query
    (sel : ('a, Types.project_v2_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "items" "ProjectV2ItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2ItemOrder" Input.jsont
          (order_by : Types.project_v2_item_order option);
        Field.opt "archivedStates" "[ProjectV2ItemArchivedState!]"
          (Jsont.list Project_v2_item_archived_state.jsont)
          archived_states;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The project's number. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The project's owner. Currently limited to organizations and users. *)
let owner (sel : ('a, Types.project_v2_owner) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "owner" "ProjectV2Owner" Field.(non_null named) sel

(** Returns true if the project is public. *)
let public : (bool, t) Selection.t =
  Field.scalar "public" "Boolean" Field.(non_null named) Jsont.bool

(** The project's readme. *)
let readme : (string option, t) Selection.t =
  Field.scalar "readme" "String" Field.named Jsont.string

(** The repositories the project is linked to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for repositories returned from the connection}} *)
let repositories ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repositories" "RepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
      ]
    sel

(** The HTTP path for this project *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The project's short description. *)
let short_description : (string option, t) Selection.t =
  Field.scalar "shortDescription" "String" Field.named Jsont.string

(** List of the status updates in the project.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let status_updates ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_status_update_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "statusUpdates" "ProjectV2StatusUpdateConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2StatusOrder" Input.jsont
          (order_by : Types.project_v2_status_order option);
      ]
    sel

(** The teams the project is linked to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for teams returned from this connection.}} *)
let teams ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.team_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "teams" "TeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "TeamOrder" Input.jsont
          (order_by : Types.team_order option);
      ]
    sel

(** Returns true if this project is a template. *)
let template : (bool, t) Selection.t =
  Field.scalar "template" "Boolean" Field.(non_null named) Jsont.bool

(** The project's name. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this project *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** A view of the project

{ul
 {- [number]: The number of a view belonging to the project}} *)
let view ~number (sel : ('a, Types.project_v2_view) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "view" "ProjectV2View" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** List of views in the project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 views returned from the connection}} *)
let views ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_view_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "views" "ProjectV2ViewConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2ViewOrder" Input.jsont
          (order_by : Types.project_v2_view_order option);
      ]
    sel

(** A workflow of the project

{ul
 {- [number]: The number of a workflow belonging to the project}} *)
let workflow ~number (sel : ('a, Types.project_v2_workflow) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "workflow" "ProjectV2Workflow" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** List of the workflows in the project

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 workflows returned from the connection}} *)
let workflows ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_workflow_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "workflows" "ProjectV2WorkflowConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2WorkflowOrder" Input.jsont
          (order_by : Types.project_v2_workflow_order option);
      ]
    sel

(** [fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 fields returned from the connection}} *)
let fields_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2"
    (fun after -> fields ?after ?first ?order_by (Connection.page sel))
    after

(** [items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 items returned from the connection}
 {- [archived_states]: Filter items by their archived state. Defaults to only returning items that are not archived.}
 {- [query]: Search query for filtering items}} *)
let items_paged ?after ?first ?order_by ?archived_states ?query
    (sel : ('a, Types.project_v2_item) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"ProjectV2"
    (fun after ->
      items ?after ?first ?order_by ?archived_states ?query
        (Connection.page sel))
    after

(** [repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for repositories returned from the connection}} *)
let repositories_paged ?after ?first ?order_by
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2"
    (fun after -> repositories ?after ?first ?order_by (Connection.page sel))
    after

(** [status_updates] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let status_updates_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_status_update) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2"
    (fun after -> status_updates ?after ?first ?order_by (Connection.page sel))
    after

(** [teams] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for teams returned from this connection.}} *)
let teams_paged ?after ?first ?order_by (sel : ('a, Types.team) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2"
    (fun after -> teams ?after ?first ?order_by (Connection.page sel))
    after

(** [views] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 views returned from the connection}} *)
let views_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_view) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"ProjectV2"
    (fun after -> views ?after ?first ?order_by (Connection.page sel))
    after

(** [workflows] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 workflows returned from the connection}} *)
let workflows_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_workflow) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2"
    (fun after -> workflows ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2" sel ids
