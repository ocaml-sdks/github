(** The object type [DeployKey].

A repository deploy key. *)

open Graphql_select

type t = Types.deploy_key

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether or not the deploy key is enabled by policy at the Enterprise or Organization level. *)
let enabled : (bool, t) Selection.t =
  Field.scalar "enabled" "Boolean" Field.(non_null named) Jsont.bool

(** The Node ID of the DeployKey object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The deploy key. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** Whether or not the deploy key is read only. *)
let read_only : (bool, t) Selection.t =
  Field.scalar "readOnly" "Boolean" Field.(non_null named) Jsont.bool

(** The deploy key title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Whether or not the deploy key has been verified. *)
let verified : (bool, t) Selection.t =
  Field.scalar "verified" "Boolean" Field.(non_null named) Jsont.bool
