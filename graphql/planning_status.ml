(** The object type [PlanningStatus].

A planning status an issue can be in. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet. *)

open Graphql_select

type t = Types.planning_status

(** The category of the planning status, which decides whether the issue is open or closed. *)
let category (sel : ('a, Types.planning_status_category) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "category" "PlanningStatusCategory" Field.(non_null named) sel

(** The Node ID of the PlanningStatus object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The display name of the planning status. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
