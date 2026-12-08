(** The input object [CheckSuiteAutoTriggerPreference].

The auto-trigger preferences that are available for check suites. *)

open Graphql_select

type t = Types.check_suite_auto_trigger_preference

(** [make ()] is the input object with the fields given.

{ul
 {- [app_id]: The node ID of the application that owns the check suite.}
 {- [setting]: Set to [true] to enable automatic creation of CheckSuite events upon pushes to the repository.}} *)
let make ~app_id ~setting () : t =
  Input.make
    [
      Input.field "appId" Id.jsont app_id;
      Input.field "setting" Jsont.bool setting;
    ]
