(** The object type [PullRequestTimelineItemsConnection].

The connection type for PullRequestTimelineItems. *)

open Graphql_select

type t = Types.pull_request_timeline_items_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.pull_request_timeline_items_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "PullRequestTimelineItemsEdge" Field.(list named) sel

(** Identifies the count of items after applying [before] and [after] filters. *)
let filtered_count : (int, t) Selection.t =
  Field.scalar "filteredCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the count of items after applying [before]/[after] filters and [first]/[last]/[skip] slicing. *)
let page_count : (int, t) Selection.t =
  Field.scalar "pageCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the date and time when the timeline was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
