(** The input object [ProjectV2Collaborator].

A collaborator to update on a project. Only one of the userId or teamId should be provided. *)

open Graphql_select

type t = Types.project_v2_collaborator

(** [make ()] is the input object with the fields given.

{ul
 {- [user_id]: The ID of the user as a collaborator.}
 {- [team_id]: The ID of the team as a collaborator.}
 {- [role]: The role to grant the collaborator}} *)
let make ?user_id ?team_id ~role () : t =
  Input.make
    [
      Input.opt "userId" Id.jsont user_id;
      Input.opt "teamId" Id.jsont team_id;
      Input.field "role" Project_v2_roles.jsont role;
    ]

(** [clear_user_id t] is [t] with [userId] set to [null]. *)
let clear_user_id (t : t) : t = Input.clear "userId" t

(** [clear_team_id t] is [t] with [teamId] set to [null]. *)
let clear_team_id (t : t) : t = Input.clear "teamId" t
