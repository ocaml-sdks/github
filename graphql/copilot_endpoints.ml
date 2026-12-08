(** The object type [CopilotEndpoints].

Copilot endpoint information *)

open Graphql_select

type t = Types.copilot_endpoints

(** Copilot API endpoint *)
let api : (string, t) Selection.t =
  Field.scalar "api" "String" Field.(non_null named) Jsont.string

(** Copilot experimentation (edge TAS) endpoint *)
let exp : (string option, t) Selection.t =
  Field.scalar "exp" "String" Field.named Jsont.string

(** Copilot origin tracker endpoint *)
let origin_tracker : (string, t) Selection.t =
  Field.scalar "originTracker" "String" Field.(non_null named) Jsont.string

(** Copilot proxy endpoint *)
let proxy : (string, t) Selection.t =
  Field.scalar "proxy" "String" Field.(non_null named) Jsont.string

(** Copilot telemetry endpoint *)
let telemetry : (string, t) Selection.t =
  Field.scalar "telemetry" "String" Field.(non_null named) Jsont.string
