(** The object type [ProjectV2View].

A view within a ProjectV2. *)

open Graphql_select

type t = Types.project_v2_view

(** The view's configuration. *)
let configuration (sel : ('a, Types.project_v2_view_configuration) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "configuration" "ProjectV2ViewConfiguration"
    Field.(non_null named)
    sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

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

(** The view's visible fields.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_field_configuration_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "fields" "ProjectV2FieldConfigurationConnection" Field.named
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

(** The project view's filter. *)
let filter : (string option, t) Selection.t =
  Field.scalar "filter" "String" Field.named Jsont.string

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

include (
  struct
    let group_by ?after ?before ?first ?last ?order_by
        (sel : ('a, Types.project_v2_field_connection) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "groupBy" "ProjectV2FieldConnection" Field.named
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
  end :
    sig
      val group_by :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?order_by:Types.project_v2_field_order ->
        ('a, Types.project_v2_field_connection) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The `ProjectV2View#order_by` API is deprecated in favour of the more \
         capable `ProjectV2View#group_by_field` API. Check out the \
         `ProjectV2View#group_by_fields` API as an example for the more \
         capable alternative. Removal on 2023-04-01 UTC."]
      (** The view's group-by field.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
    end)

(** The view's group-by field.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let group_by_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_field_configuration_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "groupByFields" "ProjectV2FieldConfigurationConnection" Field.named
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

(** The Node ID of the ProjectV2View object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The project view's layout. *)
let layout : (Types.project_v2_view_layout, t) Selection.t =
  Field.scalar "layout" "ProjectV2ViewLayout"
    Field.(non_null named)
    Project_v2_view_layout.jsont

(** The project view's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The project view's number. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The project that contains this view. *)
let project (sel : ('a, Types.project_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "project" "ProjectV2" Field.(non_null named) sel

include (
  struct
    let sort_by ?after ?before ?first ?last
        (sel : ('a, Types.project_v2_sort_by_connection) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "sortBy" "ProjectV2SortByConnection" Field.named
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val sort_by :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.project_v2_sort_by_connection) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The `ProjectV2View#sort_by` API is deprecated in favour of the more \
         capable `ProjectV2View#sort_by_fields` API. Check out the \
         `ProjectV2View#sort_by_fields` API as an example for the more capable \
         alternative. Removal on 2023-04-01 UTC."]
      (** The view's sort-by config.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** The view's sort-by config.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let sort_by_fields ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_sort_by_field_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "sortByFields" "ProjectV2SortByFieldConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

include (
  struct
    let vertical_group_by ?after ?before ?first ?last ?order_by
        (sel : ('a, Types.project_v2_field_connection) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "verticalGroupBy" "ProjectV2FieldConnection" Field.named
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
  end :
    sig
      val vertical_group_by :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?order_by:Types.project_v2_field_order ->
        ('a, Types.project_v2_field_connection) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The `ProjectV2View#vertical_group_by` API is deprecated in favour of \
         the more capable `ProjectV2View#vertical_group_by_fields` API. Check \
         out the `ProjectV2View#vertical_group_by_fields` API as an example \
         for the more capable alternative. Removal on 2023-04-01 UTC."]
      (** The view's vertical-group-by field.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
    end)

(** The view's vertical-group-by field.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let vertical_group_by_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.project_v2_field_configuration_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "verticalGroupByFields" "ProjectV2FieldConfigurationConnection"
    Field.named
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

include (
  struct
    let visible_fields ?after ?before ?first ?last ?order_by
        (sel : ('a, Types.project_v2_field_connection) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "visibleFields" "ProjectV2FieldConnection" Field.named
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
  end :
    sig
      val visible_fields :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?order_by:Types.project_v2_field_order ->
        ('a, Types.project_v2_field_connection) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The `ProjectV2View#visibleFields` API is deprecated in favour of the \
         more capable `ProjectV2View#fields` API. Check out the \
         `ProjectV2View#fields` API as an example for the more capable \
         alternative. Removal on 2023-01-01 UTC."]
      (** The view's visible fields.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
    end)

(** [fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let fields_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2View"
    (fun after ->
      Connection.or_empty (fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [group_by_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let group_by_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2View"
    (fun after ->
      Connection.or_empty
        (group_by_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [sort_by_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let sort_by_fields_paged ?after ?first
    (sel : ('a, Types.project_v2_sort_by_field) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2View"
    (fun after ->
      Connection.or_empty (sort_by_fields ?after ?first (Connection.page sel)))
    after

(** [vertical_group_by_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the project v2 fields returned from the connection.}} *)
let vertical_group_by_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.project_v2_field_configuration) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"ProjectV2View"
    (fun after ->
      Connection.or_empty
        (vertical_group_by_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [ProjectV2View] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ProjectV2View" sel ids
