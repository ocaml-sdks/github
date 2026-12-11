(** The object type [OrganizationInvitation].

An Invitation for a user to an organization. *)

open Graphql_select

type t = Types.organization_invitation

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The email address of the user invited to the organization. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The Node ID of the OrganizationInvitation object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The source of the invitation. *)
let invitation_source : (Types.organization_invitation_source, t) Selection.t =
  Field.scalar "invitationSource" "OrganizationInvitationSource"
    Field.(non_null named)
    Organization_invitation_source.jsont

(** The type of invitation that was sent (e.g. email, user). *)
let invitation_type : (Types.organization_invitation_type, t) Selection.t =
  Field.scalar "invitationType" "OrganizationInvitationType"
    Field.(non_null named)
    Organization_invitation_type.jsont

(** The user who was invited to the organization. *)
let invitee (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "invitee" "User" Field.named sel

include (
  struct
    let inviter (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
      Field.obj "inviter" "User" Field.(non_null named) sel
  end :
    sig
      val inviter : ('a, Types.user) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "`inviter` will be removed. `inviter` will be replaced by \
         `inviterActor`. Removal on 2024-07-01 UTC."]
      (** The user who created the invitation. *)
    end)

(** The user who created the invitation. *)
let inviter_actor (sel : ('a, Types.user) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "inviterActor" "User" Field.named sel

(** The organization the invite is for *)
let organization (sel : ('a, Types.organization) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organization" "Organization" Field.(non_null named) sel

(** The user's pending role in the organization (e.g. member, owner). *)
let role : (Types.organization_invitation_role, t) Selection.t =
  Field.scalar "role" "OrganizationInvitationRole"
    Field.(non_null named)
    Organization_invitation_role.jsont

(** [lookup sel ids] is [sel] on the objects of type [OrganizationInvitation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"OrganizationInvitation" sel ids
