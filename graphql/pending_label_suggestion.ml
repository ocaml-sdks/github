(** The object type [PendingLabelSuggestion].

A pending suggestion to add a label to an issue. *)

open Graphql_select

type t = Types.pending_label_suggestion

(** The actor who suggested the label. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** When the suggestion was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the PendingLabelSuggestion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The suggested label. *)
let label (sel : ('a, Types.label) Selection.t) : ('a option, t) Selection.t =
  Field.obj "label" "Label" Field.named sel

(** The rationale provided for suggesting this label. *)
let rationale : (string option, t) Selection.t =
  Field.scalar "rationale" "String" Field.named Jsont.string

(** When the suggestion was last updated. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time
