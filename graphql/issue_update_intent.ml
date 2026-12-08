(** The object type [IssueUpdateIntent].

The intent behind an agent's issue event action, including rationale and confidence. *)

open Graphql_select

type t = Types.issue_update_intent

(** The confidence level the agent had when performing this action. *)
let confidence : (Types.issue_event_confidence_level option, t) Selection.t =
  Field.scalar "confidence" "IssueEventConfidenceLevel" Field.named
    Issue_event_confidence_level.jsont

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** Opaque identifier for the underlying intent. Carries the DB bigint as a String. *)
let intent_id : (string option, t) Selection.t =
  Field.scalar "intentId" "String" Field.named Jsont.string

(** The reasoning or explanation text for the event. *)
let rationale : (string option, t) Selection.t =
  Field.scalar "rationale" "String" Field.named Jsont.string
