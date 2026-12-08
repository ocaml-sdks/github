(** The input object [CheckRunAction].

Possible further actions the integrator can perform. *)

open Graphql_select

type t = Types.check_run_action

(** [make ()] is the input object with the fields given.

{ul
 {- [label]: The text to be displayed on a button in the web UI.}
 {- [description]: A short explanation of what this action would do.}
 {- [identifier]: A reference for the action on the integrator's system.}} *)
let make ~label ~description ~identifier () : t =
  Input.make
    [
      Input.field "label" Jsont.string label;
      Input.field "description" Jsont.string description;
      Input.field "identifier" Jsont.string identifier;
    ]
