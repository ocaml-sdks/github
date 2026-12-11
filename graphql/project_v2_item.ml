(** The object type [ProjectV2Item].

An item within a Project. *)

open Graphql_select

type t = Types.project_v2_item

(** The content of the referenced draft issue, issue, pull request *)
let content (sel : ('a, Types.project_v2_item_content) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "content" "ProjectV2ItemContent" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The actor who created the item. *)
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

(** The field value of the first project field which matches the 'name' argument that is set on the item.

{ul
 {- [name]: The name of the field to return the field value of}} *)
let field_value_by_name ~name
    (sel : ('a, Types.project_v2_item_field_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fieldValueByName" "ProjectV2ItemFieldValue" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** The field values that are set on the item.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 item field values returned from the connection}} *)
let field_values ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_item_field_value_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "fieldValues" "ProjectV2ItemFieldValueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2ItemFieldValueOrder" Input.jsont
          (order_by : Types.project_v2_item_field_value_order option);
      ]
    sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the ProjectV2Item object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether the item is archived. *)
let is_archived : (bool, t) Selection.t =
  Field.scalar "isArchived" "Boolean" Field.(non_null named) Jsont.bool

(** The project that contains this item. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

(** The type of the item. *)
let type_ : (Types.project_v2_item_type, t) Selection.t =
  Field.scalar "type" "ProjectV2ItemType"
    Field.(non_null named)
    Project_v2_item_type.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [field_values] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for project v2 item field values returned from the connection}} *)
let field_values_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_item_field_value) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2Item"
    (fun after -> field_values ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2Item] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2Item" sel ids
