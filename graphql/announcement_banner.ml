(** The object type [AnnouncementBanner].

An announcement banner for an enterprise or organization. *)

open Graphql_select

type t = Types.announcement_banner

(** The date the announcement was created *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The expiration date of the announcement, if any *)
let expires_at : (Ptime.t option, t) Selection.t =
  Field.scalar "expiresAt" "DateTime" Field.named Scalar.date_time

(** Whether the announcement can be dismissed by the user *)
let is_user_dismissible : (bool, t) Selection.t =
  Field.scalar "isUserDismissible" "Boolean" Field.(non_null named) Jsont.bool

(** The text of the announcement *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string
