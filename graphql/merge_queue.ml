(** The object type [MergeQueue].

The queue of pull request entries to be merged into a protected branch in a repository. *)

open Graphql_select

type t = Types.merge_queue

(** The configuration for this merge queue *)
let configuration (sel : ('a, Types.merge_queue_configuration) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "configuration" "MergeQueueConfiguration" Field.named sel

(** The entries in the queue

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let entries ?after ?before ?first ?last
    (sel : ('a, Types.merge_queue_entry_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "entries" "MergeQueueEntryConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the MergeQueue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The estimated time in seconds until a newly added entry would be merged *)
let next_entry_estimated_time_to_merge : (int option, t) Selection.t =
  Field.scalar "nextEntryEstimatedTimeToMerge" "Int" Field.named
    Scalar.small_int

(** The repository this merge queue belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** The HTTP path for this merge queue *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this merge queue *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [entries] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let entries_paged ?after ?first
    (sel : ('a, Types.merge_queue_entry) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"MergeQueue"
    (fun after ->
      Connection.or_empty (entries ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [MergeQueue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"MergeQueue" sel ids
