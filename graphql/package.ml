(** The object type [Package].

Information for an uploaded package. *)

open Graphql_select

type t = Types.package

(** The Node ID of the Package object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Find the latest version for the package. *)
let latest_version (sel : ('a, Types.package_version) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestVersion" "PackageVersion" Field.named sel

(** Identifies the name of the package. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Identifies the type of the package. *)
let package_type : (Types.package_type, t) Selection.t =
  Field.scalar "packageType" "PackageType"
    Field.(non_null named)
    Package_type.jsont

(** The repository this package belongs to. *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** Statistics about package activity. *)
let statistics (sel : ('a, Types.package_statistics) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "statistics" "PackageStatistics" Field.named sel

(** Find package version by version string.

{ul
 {- [version]: The package version.}} *)
let version ~version (sel : ('a, Types.package_version) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "version" "PackageVersion" Field.named
    ~args:[ Field.arg "version" "String!" Jsont.string version ]
    sel

(** list of versions for this package

{ul
 {- [order_by]: Ordering of the returned packages.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let versions ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.package_version_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "versions" "PackageVersionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "PackageVersionOrder" Input.jsont
          (order_by : Types.package_version_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [versions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering of the returned packages.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let versions_paged ?order_by ?after ?first
    (sel : ('a, Types.package_version) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Package"
    (fun after -> versions ?order_by ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Package] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Package" sel ids
