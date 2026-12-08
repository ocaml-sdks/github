(** The object type [ProfileItemShowcase].

A curatable list of repositories relating to a repository owner, which defaults to showing the most popular repositories they own. *)

open Graphql_select

type t = Types.profile_item_showcase

(** Whether or not the owner has pinned any repositories or gists. *)
let has_pinned_items : (bool, t) Selection.t =
  Field.scalar "hasPinnedItems" "Boolean" Field.(non_null named) Jsont.bool

(** The repositories and gists in the showcase. If the profile owner has any pinned items, those will be returned. Otherwise, the profile owner's popular repositories will be returned.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let items ?after ?before ?first ?last
    (sel : ('a, Types.pinnable_item_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "items" "PinnableItemConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel
