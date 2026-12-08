(** The input object [DismissalRestrictionInput].

Specify people, teams, or apps allowed to dismiss pull request reviews. *)

open Graphql_select

type t = Types.dismissal_restriction_input

(** [make ()] is the input object with the fields given.

{ul
 {- [allowed_actors]: Specify people, teams, or apps allowed to dismiss pull request reviews.}
 {- [enabled]: Whether to restrict review dismissal to specific actors.}} *)
let make ?allowed_actors ~enabled () : t =
  Input.make
    [
      Input.opt "allowedActors" (Jsont.list Id.jsont) allowed_actors;
      Input.field "enabled" Jsont.bool enabled;
    ]

(** [clear_allowed_actors t] is [t] with [allowedActors] set to [null]. *)
let clear_allowed_actors (t : t) : t = Input.clear "allowedActors" t
