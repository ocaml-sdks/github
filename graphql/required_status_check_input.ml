(** The input object [RequiredStatusCheckInput].

Specifies the attributes for a new or updated required status check. *)

open Graphql_select

type t = Types.required_status_check_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~context () |> clear_app_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [context]: Status check context that must pass for commits to be accepted to the matching branch.}
 {- [app_id]: The ID of the App that must set the status in order for it to be accepted. Omit this value to use whichever app has recently been setting this status, or use "any" to allow any app to set the status.}} *)
let make ~context ?app_id () : t =
  Input.make
    [
      Input.field "context" Jsont.string context;
      Input.opt "appId" Id.jsont app_id;
    ]

(** [clear_app_id t] is [t] with the field [appId] set to [null], whatever [make] gave it. This is not the same as leaving [~app_id] out of [make]: see {!make}. *)
let clear_app_id (t : t) : t = Input.clear "appId" t
