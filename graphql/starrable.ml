(** The interface [Starrable].

Things that can be starred. *)

open Graphql_select

type t = Types.starrable

(** The Node ID of the Starrable object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Returns a count of how many stargazers there are on this object *)
let stargazer_count : (int, t) Selection.t =
  Field.scalar "stargazerCount" "Int" Field.(non_null named) Scalar.small_int

(** A list of users who have starred this starrable.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let stargazers ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.stargazer_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "stargazers" "StargazerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "StarOrder" Input.jsont
          (order_by : Types.star_order option);
      ]
    sel

(** Returns a boolean indicating whether the viewing user has starred this starrable. *)
let viewer_has_starred : (bool, t) Selection.t =
  Field.scalar "viewerHasStarred" "Boolean" Field.(non_null named) Jsont.bool

(** [on_gist sel] is [sel] on the objects of type [Gist], and [None] on the others. *)
let on_gist (sel : ('a, Types.gist) Selection.t) : ('a option, t) Selection.t =
  Field.on "Gist" [ "Gist" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_topic sel] is [sel] on the objects of type [Topic], and [None] on the others. *)
let on_topic (sel : ('a, Types.topic) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Topic" [ "Topic" ] sel
