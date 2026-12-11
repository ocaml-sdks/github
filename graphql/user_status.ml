(** The object type [UserStatus].

The user's description of what they're currently doing. *)

open Graphql_select

type t = Types.user_status

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** An emoji summarizing the user's status. *)
let emoji : (string option, t) Selection.t =
  Field.scalar "emoji" "String" Field.named Jsont.string

(** The status emoji as HTML. *)
let emoji_html : (Types.html option, t) Selection.t =
  Field.scalar "emojiHTML" "HTML" Field.named Html.jsont

(** If set, the status will not be shown after this date. *)
let expires_at : (Ptime.t option, t) Selection.t =
  Field.scalar "expiresAt" "DateTime" Field.named Scalar.date_time

(** The Node ID of the UserStatus object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this status indicates the user is not fully available on GitHub. *)
let indicates_limited_availability : (bool, t) Selection.t =
  Field.scalar "indicatesLimitedAvailability" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** A brief message describing what the user is doing. *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string

(** The organization whose members can see this status. If null, this status is publicly visible. *)
let organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "organization" "Organization" Field.named sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user who has this status. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel

(** [lookup sel ids] is [sel] on the objects of type [UserStatus] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"UserStatus" sel ids
