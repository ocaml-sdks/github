(** The object type [EnterpriseAdministratorInvitation].

An invitation for a user to become an owner or billing manager of an enterprise. *)

open Graphql_select

type t = Types.enterprise_administrator_invitation

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The email of the person who was invited to the enterprise. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The enterprise the invitation is for. *)
let enterprise (sel : ('a, Types.enterprise) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "enterprise" "Enterprise" Field.(non_null named) sel

(** The Node ID of the EnterpriseAdministratorInvitation object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The user who was invited to the enterprise. *)
let invitee (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "invitee" "User" Field.named sel

(** The user who created the invitation. *)
let inviter (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "inviter" "User" Field.named sel

(** The invitee's pending role in the enterprise (owner or billing_manager). *)
let role : (Types.enterprise_administrator_role, t) Selection.t =
  Field.scalar "role" "EnterpriseAdministratorRole"
    Field.(non_null named)
    Enterprise_administrator_role.jsont
