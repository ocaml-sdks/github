(** The object type [DismissalRestriction].

Specify people, teams, or apps allowed to dismiss pull request reviews. *)

open Graphql_select

type t = Types.dismissal_restriction

(** Specify people, teams, or apps allowed to dismiss pull request reviews. *)
let allowed_actors : (Types.any Id.t list option, t) Selection.t =
  Field.scalar "allowedActors" "ID" Field.(list (non_null named)) Id.jsont

(** Whether to restrict review dismissal to specific actors. *)
let enabled : (bool, t) Selection.t =
  Field.scalar "enabled" "Boolean" Field.(non_null named) Jsont.bool
