(** The object type [EnterpriseServerUserAccountEmail].

An email belonging to a user account on an Enterprise Server installation. *)

open Graphql_select

type t = Types.enterprise_server_user_account_email

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The email address. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** The Node ID of the EnterpriseServerUserAccountEmail object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Indicates whether this is the primary email of the associated user account. *)
let is_primary : (bool, t) Selection.t =
  Field.scalar "isPrimary" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The user account to which the email belongs. *)
let user_account (sel : ('a, Types.enterprise_server_user_account) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "userAccount" "EnterpriseServerUserAccount"
    Field.(non_null named)
    sel

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseServerUserAccountEmail] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseServerUserAccountEmail" sel ids
