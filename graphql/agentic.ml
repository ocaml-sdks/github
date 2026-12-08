(** The interface [Agentic].

Copilot Agentic fields in context of the current viewer. *)

open Graphql_select

type t = Types.agentic

(** Channel value for subscribing to live updates for session creations. *)
let viewer_copilot_agent_creates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentCreatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for session log updates. *)
let viewer_copilot_agent_log_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentLogUpdatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for task updates. *)
let viewer_copilot_agent_task_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentTaskUpdatesChannel" "String" Field.named
    Jsont.string

(** Channel value for subscribing to live updates for session updates. *)
let viewer_copilot_agent_updates_channel : (string option, t) Selection.t =
  Field.scalar "viewerCopilotAgentUpdatesChannel" "String" Field.named
    Jsont.string

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
