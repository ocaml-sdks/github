(** The object type [DependencyGraphManifest].

Dependency manifest for a repository *)

open Graphql_select

type t = Types.dependency_graph_manifest

(** Path to view the manifest file blob *)
let blob_path : (string, t) Selection.t =
  Field.scalar "blobPath" "String" Field.(non_null named) Jsont.string

(** A list of manifest dependencies

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let dependencies ?after ?before ?first ?last
    (sel : ('a, Types.dependency_graph_dependency_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "dependencies" "DependencyGraphDependencyConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The number of dependencies listed in the manifest *)
let dependencies_count : (int option, t) Selection.t =
  Field.scalar "dependenciesCount" "Int" Field.named Scalar.small_int

(** Is the manifest too big to parse? *)
let exceeds_max_size : (bool, t) Selection.t =
  Field.scalar "exceedsMaxSize" "Boolean" Field.(non_null named) Jsont.bool

(** Fully qualified manifest filename *)
let filename : (string, t) Selection.t =
  Field.scalar "filename" "String" Field.(non_null named) Jsont.string

(** The Node ID of the DependencyGraphManifest object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Were we able to parse the manifest? *)
let parseable : (bool, t) Selection.t =
  Field.scalar "parseable" "Boolean" Field.(non_null named) Jsont.bool

(** The repository containing the manifest *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** [dependencies] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let dependencies_paged ?after ?first
    (sel : ('a, Types.dependency_graph_dependency) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"DependencyGraphManifest"
    (fun after ->
      Connection.or_empty (dependencies ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [DependencyGraphManifest] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DependencyGraphManifest" sel ids
