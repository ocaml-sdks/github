(** The input object [PendingIssueSuggestionRef].

A reference to a single pending issue suggestion to apply. *)

open Graphql_select

type t = Types.pending_issue_suggestion_ref

(** [make ()] is the input object with the fields given.

{ul
 {- [kind]: The kind of suggestion to apply.}
 {- [issue_type_id]: The ID of the suggested issue type. Required when kind is TYPE.}
 {- [label_id]: The ID of the suggested label. Required when kind is LABEL.}
 {- [issue_field_id]: The ID of the suggested issue field. Required when kind is FIELD.}
 {- [assignee_id]: The ID of the suggested assignee. Required when kind is ASSIGNEE.}} *)
let make ~kind ?issue_type_id ?label_id ?issue_field_id ?assignee_id () : t =
  Input.make
    [
      Input.field "kind" Pending_issue_suggestion_kind.jsont kind;
      Input.opt "issueTypeId" Id.jsont issue_type_id;
      Input.opt "labelId" Id.jsont label_id;
      Input.opt "issueFieldId" Id.jsont issue_field_id;
      Input.opt "assigneeId" Id.jsont assignee_id;
    ]

(** [clear_issue_type_id t] is [t] with [issueTypeId] set to [null]. *)
let clear_issue_type_id (t : t) : t = Input.clear "issueTypeId" t

(** [clear_label_id t] is [t] with [labelId] set to [null]. *)
let clear_label_id (t : t) : t = Input.clear "labelId" t

(** [clear_issue_field_id t] is [t] with [issueFieldId] set to [null]. *)
let clear_issue_field_id (t : t) : t = Input.clear "issueFieldId" t

(** [clear_assignee_id t] is [t] with [assigneeId] set to [null]. *)
let clear_assignee_id (t : t) : t = Input.clear "assigneeId" t
