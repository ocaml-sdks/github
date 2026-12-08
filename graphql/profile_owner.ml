(** The interface [ProfileOwner].

Represents any entity on GitHub that has a profile page. *)

open Graphql_select

type t = Types.profile_owner

(** Determine if this repository owner has any items that can be pinned to their profile.

{ul
 {- [type_]: Filter to only a particular kind of pinnable item.}} *)
let any_pinnable_items ?type_ () : (bool, t) Selection.t =
  Field.scalar "anyPinnableItems" "Boolean"
    Field.(non_null named)
    ~args:[ Field.opt "type" "PinnableItemType" Pinnable_item_type.jsont type_ ]
    Jsont.bool

(** The public profile email. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The Node ID of the ProfileOwner object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Showcases a selection of repositories and gists that the profile owner has either curated or that have been selected automatically based on popularity. *)
let item_showcase (sel : ('a, Types.profile_item_showcase) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "itemShowcase" "ProfileItemShowcase" Field.(non_null named) sel

(** The public profile location. *)
let location : (string option, t) Selection.t =
  Field.scalar "location" "String" Field.named Jsont.string

(** The username used to login. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** The public profile name. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** A list of repositories and gists this profile owner can pin to their profile.

{ul
 {- [types]: Filter the types of pinnable items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinnable_items ?types ?after ?before ?first ?last
    (sel : ('a, Types.pinnable_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pinnableItems" "PinnableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "types" "[PinnableItemType!]"
          (Jsont.list Pinnable_item_type.jsont)
          types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of repositories and gists this profile owner has pinned to their profile

{ul
 {- [types]: Filter the types of pinned items that are returned.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinned_items ?types ?after ?before ?first ?last
    (sel : ('a, Types.pinnable_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pinnedItems" "PinnableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "types" "[PinnableItemType!]"
          (Jsont.list Pinnable_item_type.jsont)
          types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns how many more items this profile owner can pin to their profile. *)
let pinned_items_remaining : (int, t) Selection.t =
  Field.scalar "pinnedItemsRemaining" "Int"
    Field.(non_null named)
    Scalar.small_int

(** Can the viewer pin repositories and gists to the profile? *)
let viewer_can_change_pinned_items : (bool, t) Selection.t =
  Field.scalar "viewerCanChangePinnedItems" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The public profile website URL. *)
let website_url : (Types.uri option, t) Selection.t =
  Field.scalar "websiteUrl" "URI" Field.named Uri.jsont

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
