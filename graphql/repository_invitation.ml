(** The object type [RepositoryInvitation].

An invitation for a user to be added to a repository. *)

open Graphql_select

type t = Types.repository_invitation

(** The email address that received the invitation. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The Node ID of the RepositoryInvitation object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The user who received the invitation. *)
let invitee (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "invitee" "User" Field.named sel

(** The user who created the invitation. *)
let inviter (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "inviter" "User" Field.(non_null named) sel

(** The permalink for this repository invitation. *)
let permalink : (Types.uri, t) Selection.t =
  Field.scalar "permalink" "URI" Field.(non_null named) Uri.jsont

(** The permission granted on this repository by this invitation. *)
let permission : (Types.repository_permission, t) Selection.t =
  Field.scalar "permission" "RepositoryPermission"
    Field.(non_null named)
    Repository_permission.jsont

(** The Repository the user is invited to. *)
let repository (sel : ('a, Types.repository_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "RepositoryInfo" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [RepositoryInvitation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"RepositoryInvitation" sel ids
