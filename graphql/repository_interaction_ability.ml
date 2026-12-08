(** The object type [RepositoryInteractionAbility].

Repository interaction limit that applies to this object. *)

open Graphql_select

type t = Types.repository_interaction_ability

(** The time the currently active limit expires. *)
let expires_at : (Ptime.t option, t) Selection.t =
  Field.scalar "expiresAt" "DateTime" Field.named Scalar.date_time

(** The current limit that is enabled on this object. *)
let limit : (Types.repository_interaction_limit, t) Selection.t =
  Field.scalar "limit" "RepositoryInteractionLimit"
    Field.(non_null named)
    Repository_interaction_limit.jsont

(** The origin of the currently active interaction limit. *)
let origin : (Types.repository_interaction_limit_origin, t) Selection.t =
  Field.scalar "origin" "RepositoryInteractionLimitOrigin"
    Field.(non_null named)
    Repository_interaction_limit_origin.jsont
