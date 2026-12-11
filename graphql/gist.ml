(** The object type [Gist].

A Gist. *)

open Graphql_select

type t = Types.gist

(** A list of comments associated with the gist

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let comments ?after ?before ?first ?last
    (sel : ('a, Types.gist_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "GistCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The gist description. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The files in this gist.

{ul
 {- [limit]: The maximum number of files to return.}
 {- [oid]: The oid of the files to return}} *)
let files ?limit ?oid (sel : ('a, Types.gist_file) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "files" "GistFile"
    Field.(list named)
    ~args:
      [
        Field.opt "limit" "Int" Scalar.small_int limit;
        Field.opt "oid" "GitObjectID" Git_object_id.jsont oid;
      ]
    sel

(** A list of forks associated with the gist

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for gists returned from the connection}} *)
let forks ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.gist_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "forks" "GistConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "GistOrder" Input.jsont
          (order_by : Types.gist_order option);
      ]
    sel

(** The Node ID of the Gist object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies if the gist is a fork. *)
let is_fork : (bool, t) Selection.t =
  Field.scalar "isFork" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the gist is public or not. *)
let is_public : (bool, t) Selection.t =
  Field.scalar "isPublic" "Boolean" Field.(non_null named) Jsont.bool

(** The gist name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The gist owner. *)
let owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "owner" "RepositoryOwner" Field.named sel

(** Identifies when the gist was last pushed to. *)
let pushed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "pushedAt" "DateTime" Field.named Scalar.date_time

(** The HTML path to this resource. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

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

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this Gist. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Returns a boolean indicating whether the viewing user has starred this starrable. *)
let viewer_has_starred : (bool, t) Selection.t =
  Field.scalar "viewerHasStarred" "Boolean" Field.(non_null named) Jsont.bool

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?after ?first (sel : ('a, Types.gist_comment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Gist"
    (fun after -> comments ?after ?first (Connection.page sel))
    after

(** [forks] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for gists returned from the connection}} *)
let forks_paged ?after ?first ?order_by (sel : ('a, Types.gist) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Gist"
    (fun after -> forks ?after ?first ?order_by (Connection.page sel))
    after

(** [stargazers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let stargazers_paged ?after ?first ?order_by
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Gist"
    (fun after -> stargazers ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Gist] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Gist" sel ids
