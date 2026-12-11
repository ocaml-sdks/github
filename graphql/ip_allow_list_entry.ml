(** The object type [IpAllowListEntry].

An IP address or range of addresses that is allowed to access an owner's resources. *)

open Graphql_select

type t = Types.ip_allow_list_entry

(** A single IP address or range of IP addresses in CIDR notation. *)
let allow_list_value : (string, t) Selection.t =
  Field.scalar "allowListValue" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the IpAllowListEntry object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether the entry is currently active. *)
let is_active : (bool, t) Selection.t =
  Field.scalar "isActive" "Boolean" Field.(non_null named) Jsont.bool

(** The name of the IP allow list entry. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The owner of the IP allow list entry. *)
let owner (sel : ('a, Types.ip_allow_list_owner) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "owner" "IpAllowListOwner" Field.(non_null named) sel

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [IpAllowListEntry] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"IpAllowListEntry" sel ids
