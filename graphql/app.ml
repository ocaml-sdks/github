(** The object type [App].

A GitHub App. *)

open Graphql_select

type t = Types.app

(** The client ID of the app. *)
let client_id : (string option, t) Selection.t =
  Field.scalar "clientId" "String" Field.named Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The description of the app. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the App object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The IP addresses of the app.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for IP allow list entries returned.}} *)
let ip_allow_list_entries ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.ip_allow_list_entry_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "ipAllowListEntries" "IpAllowListEntryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IpAllowListEntryOrder" Input.jsont
          (order_by : Types.ip_allow_list_entry_order option);
      ]
    sel

(** The hex color code, without the leading '#', for the logo background. *)
let logo_background_color : (string, t) Selection.t =
  Field.scalar "logoBackgroundColor" "String"
    Field.(non_null named)
    Jsont.string

(** A URL pointing to the app's logo.

{ul
 {- [size]: The size of the resulting image.}} *)
let logo_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "logoUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The name of the app. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A slug based on the name of the app for use in URLs. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The URL to the app's homepage. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [ip_allow_list_entries] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for IP allow list entries returned.}} *)
let ip_allow_list_entries_paged ?after ?first ?order_by
    (sel : ('a, Types.ip_allow_list_entry) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"App"
    (fun after ->
      ip_allow_list_entries ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [App] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"App" sel ids
