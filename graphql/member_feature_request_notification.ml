(** The object type [MemberFeatureRequestNotification].

Represents a member feature request notification *)

open Graphql_select

type t = Types.member_feature_request_notification

(** Represents member feature request body containing entity name and the number of feature requests *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The Node ID of the MemberFeatureRequestNotification object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Represents member feature request notification title *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time
