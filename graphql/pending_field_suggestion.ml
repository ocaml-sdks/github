(** The object type [PendingFieldSuggestion].

A pending suggestion to set an issue field's value. *)

open Graphql_select

type t = Types.pending_field_suggestion

(** The actor who suggested the field value. *)
let actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "actor" "Actor" Field.named sel

(** When the suggestion was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the PendingFieldSuggestion object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The issue field the suggestion targets. *)
let issue_field (sel : ('a, Types.issue_fields) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueField" "IssueFields" Field.named sel

(** The rationale provided for suggesting this field value. *)
let rationale : (string option, t) Selection.t =
  Field.scalar "rationale" "String" Field.named Jsont.string

(** The suggested value for the field, as a string representation of the value originally provided. *)
let suggested_value : (string option, t) Selection.t =
  Field.scalar "suggestedValue" "String" Field.named Jsont.string

(** When the suggestion was last updated. *)
let updated_at : (Ptime.t option, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.named Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [PendingFieldSuggestion] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PendingFieldSuggestion" sel ids
