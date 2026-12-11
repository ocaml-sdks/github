(** The object type [UserList].

A user-curated list of repositories *)

open Graphql_select

type t = Types.user_list

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The description of this list *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The Node ID of the UserList object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not this list is private *)
let is_private : (bool, t) Selection.t =
  Field.scalar "isPrivate" "Boolean" Field.(non_null named) Jsont.bool

(** The items associated with this list

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let items ?after ?before ?first ?last
    (sel : ('a, Types.user_list_items_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "items" "UserListItemsConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The date and time at which this list was created or last had items added to it *)
let last_added_at : (Ptime.t, t) Selection.t =
  Field.scalar "lastAddedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The name of this list *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The slug of this list *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user to which this list belongs *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel

(** [items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let items_paged ?after ?first (sel : ('a, Types.user_list_items) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"UserList"
    (fun after -> items ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [UserList] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UserList" sel ids
