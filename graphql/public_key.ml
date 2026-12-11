(** The object type [PublicKey].

A user's public key. *)

open Graphql_select

type t = Types.public_key

(** The last time this authorization was used to perform an action. Values will be null for keys not owned by the user. *)
let accessed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "accessedAt" "DateTime" Field.named Scalar.date_time

(** Identifies the date and time when the key was created. Keys created before March 5th, 2014 have inaccurate values. Values will be null for keys not owned by the user. *)
let created_at : (Ptime.t option, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.named Scalar.date_time

(** The fingerprint for this PublicKey. *)
let fingerprint : (string, t) Selection.t =
  Field.scalar "fingerprint" "String" Field.(non_null named) Jsont.string

(** The Node ID of the PublicKey object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether this PublicKey is read-only or not. Values will be null for keys not owned by the user. *)
let is_read_only : (bool option, t) Selection.t =
  Field.scalar "isReadOnly" "Boolean" Field.named Jsont.bool

(** The public key string. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the key was updated. Keys created before March 5th, 2014 may have inaccurate values. Values will be null for keys not owned by the user. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [PublicKey] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PublicKey" sel ids
