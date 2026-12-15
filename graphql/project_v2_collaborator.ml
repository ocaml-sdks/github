(** The input object [ProjectV2Collaborator].

A collaborator to update on a project. Only one of the userId or teamId should be provided. *)

open Graphql_select

type t = Types.project_v2_collaborator

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~role () |> clear_user_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_user_id t] is [t] with the field [userId] set to [null], whatever [make] gave it. This is not the same as leaving [~user_id] out of [make]: see {!make}. *)
let clear_user_id (t : t) : t = Input.clear "userId" t

(** [clear_team_id t] is [t] with the field [teamId] set to [null], whatever [make] gave it. This is not the same as leaving [~team_id] out of [make]: see {!make}. *)
let clear_team_id (t : t) : t = Input.clear "teamId" t
