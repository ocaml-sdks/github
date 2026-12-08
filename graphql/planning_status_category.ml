(** The object type [PlanningStatusCategory].

The category of a planning status, which decides whether the issue is open or closed. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet. *)

open Graphql_select

type t = Types.planning_status_category

(** A stable identifier for the category, such as [backlog], [planned], [started], [completed], [not_planned] or [duplicate]. Clients should expect new keys to be added. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The display name of the category. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The state an issue in this category has. *)
let state : (Types.issue_state, t) Selection.t =
  Field.scalar "state" "IssueState" Field.(non_null named) Issue_state.jsont

(** The reason a closed issue in this category was closed, or null when the category is open. *)
let state_reason : (Types.issue_state_reason option, t) Selection.t =
  Field.scalar "stateReason" "IssueStateReason" Field.named
    Issue_state_reason.jsont
