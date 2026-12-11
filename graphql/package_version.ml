(** The object type [PackageVersion].

Information about a specific package version. *)

open Graphql_select

type t = Types.package_version

(** List of files associated with this package version

{ul
 {- [order_by]: Ordering of the returned package files.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let files ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.package_file_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "files" "PackageFileConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "PackageFileOrder" Input.jsont
          (order_by : Types.package_file_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the PackageVersion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The package associated with this version. *)
let package (sel : ('a, Types.package) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "package" "Package" Field.named sel

(** The platform this version was built for. *)
let platform : (string option, t) Selection.t =
  Field.scalar "platform" "String" Field.named Jsont.string

(** Whether or not this version is a pre-release. *)
let pre_release : (bool, t) Selection.t =
  Field.scalar "preRelease" "Boolean" Field.(non_null named) Jsont.bool

(** The README of this package version. *)
let readme : (string option, t) Selection.t =
  Field.scalar "readme" "String" Field.named Jsont.string

(** The release associated with this package version. *)
let release (sel : ('a, Types.release) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "release" "Release" Field.named sel

(** Statistics about package activity. *)
let statistics (sel : ('a, Types.package_version_statistics) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "statistics" "PackageVersionStatistics" Field.named sel

(** The package version summary. *)
let summary : (string option, t) Selection.t =
  Field.scalar "summary" "String" Field.named Jsont.string

(** The version string. *)
let version : (string, t) Selection.t =
  Field.scalar "version" "String" Field.(non_null named) Jsont.string

(** [files] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering of the returned package files.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let files_paged ?order_by ?after ?first
    (sel : ('a, Types.package_file) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PackageVersion"
    (fun after -> files ?order_by ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [PackageVersion] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PackageVersion" sel ids
