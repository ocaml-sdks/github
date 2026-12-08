(** The object type [CodeScanningTool].

A tool that must provide code scanning results for this rule to pass. *)

open Graphql_select

type t = Types.code_scanning_tool

(** The severity level at which code scanning results that raise alerts block a reference update. For more information on alert severity levels, see "About code scanning alerts." *)
let alerts_threshold : (string, t) Selection.t =
  Field.scalar "alertsThreshold" "String" Field.(non_null named) Jsont.string

(** The severity level at which code scanning results that raise security alerts block a reference update. For more information on security severity levels, see "About code scanning alerts." *)
let security_alerts_threshold : (string, t) Selection.t =
  Field.scalar "securityAlertsThreshold" "String"
    Field.(non_null named)
    Jsont.string

(** The name of a code scanning tool *)
let tool : (string, t) Selection.t =
  Field.scalar "tool" "String" Field.(non_null named) Jsont.string
