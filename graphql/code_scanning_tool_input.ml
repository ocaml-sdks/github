(** The input object [CodeScanningToolInput].

A tool that must provide code scanning results for this rule to pass. *)

open Graphql_select

type t = Types.code_scanning_tool_input

(** [make ()] is the input object with the fields given.

{ul
 {- [alerts_threshold]: The severity level at which code scanning results that raise alerts block a reference update. For more information on alert severity levels, see "About code scanning alerts."}
 {- [security_alerts_threshold]: The severity level at which code scanning results that raise security alerts block a reference update. For more information on security severity levels, see "About code scanning alerts."}
 {- [tool]: The name of a code scanning tool}} *)
let make ~alerts_threshold ~security_alerts_threshold ~tool () : t =
  Input.make
    [
      Input.field "alertsThreshold" Jsont.string alerts_threshold;
      Input.field "securityAlertsThreshold" Jsont.string
        security_alerts_threshold;
      Input.field "tool" Jsont.string tool;
    ]
