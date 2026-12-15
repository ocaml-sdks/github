(** The input object [DismissalRestrictionInput].

Specify people, teams, or apps allowed to dismiss pull request reviews. *)

open Graphql_select

type t = Types.dismissal_restriction_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~enabled () |> clear_allowed_actors]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [allowed_actors]: Specify people, teams, or apps allowed to dismiss pull request reviews.}
 {- [enabled]: Whether to restrict review dismissal to specific actors.}} *)
let make ?allowed_actors ~enabled () : t =
  Input.make
    [
      Input.opt "allowedActors" (Jsont.list Id.jsont) allowed_actors;
      Input.field "enabled" Jsont.bool enabled;
    ]

(** [clear_allowed_actors t] is [t] with the field [allowedActors] set to [null], whatever [make] gave it. This is not the same as leaving [~allowed_actors] out of [make]: see {!make}. *)
let clear_allowed_actors (t : t) : t = Input.clear "allowedActors" t
