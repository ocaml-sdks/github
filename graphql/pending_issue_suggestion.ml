(** The union [PendingIssueSuggestion].

A pending suggestion for an issue. May target the issue's type, labels, field values, assignees, or close state. *)

open Graphql_select

type t = Types.pending_issue_suggestion

(** [on_pending_assignee_suggestion sel] is [sel] on the objects of type [PendingAssigneeSuggestion], and [None] on the others. *)
let on_pending_assignee_suggestion
    (sel : ('a, Types.pending_assignee_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingAssigneeSuggestion" [ "PendingAssigneeSuggestion" ] sel

(** [on_pending_close_suggestion sel] is [sel] on the objects of type [PendingCloseSuggestion], and [None] on the others. *)
let on_pending_close_suggestion
    (sel : ('a, Types.pending_close_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingCloseSuggestion" [ "PendingCloseSuggestion" ] sel

(** [on_pending_field_suggestion sel] is [sel] on the objects of type [PendingFieldSuggestion], and [None] on the others. *)
let on_pending_field_suggestion
    (sel : ('a, Types.pending_field_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingFieldSuggestion" [ "PendingFieldSuggestion" ] sel

(** [on_pending_label_suggestion sel] is [sel] on the objects of type [PendingLabelSuggestion], and [None] on the others. *)
let on_pending_label_suggestion
    (sel : ('a, Types.pending_label_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingLabelSuggestion" [ "PendingLabelSuggestion" ] sel

(** [on_pending_type_suggestion sel] is [sel] on the objects of type [PendingTypeSuggestion], and [None] on the others. *)
let on_pending_type_suggestion
    (sel : ('a, Types.pending_type_suggestion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PendingTypeSuggestion" [ "PendingTypeSuggestion" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "PendingAssigneeSuggestion";
      "PendingCloseSuggestion";
      "PendingFieldSuggestion";
      "PendingLabelSuggestion";
      "PendingTypeSuggestion";
    ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(pending_assignee_suggestion :
       ('a, Types.pending_assignee_suggestion) Selection.t option)
    ?(pending_close_suggestion :
       ('a, Types.pending_close_suggestion) Selection.t option)
    ?(pending_field_suggestion :
       ('a, Types.pending_field_suggestion) Selection.t option)
    ?(pending_label_suggestion :
       ('a, Types.pending_label_suggestion) Selection.t option)
    ?(pending_type_suggestion :
       ('a, Types.pending_type_suggestion) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "PendingAssigneeSuggestion" [ "PendingAssigneeSuggestion" ])
        pending_assignee_suggestion;
      Option.map
        (Field.case "PendingCloseSuggestion" [ "PendingCloseSuggestion" ])
        pending_close_suggestion;
      Option.map
        (Field.case "PendingFieldSuggestion" [ "PendingFieldSuggestion" ])
        pending_field_suggestion;
      Option.map
        (Field.case "PendingLabelSuggestion" [ "PendingLabelSuggestion" ])
        pending_label_suggestion;
      Option.map
        (Field.case "PendingTypeSuggestion" [ "PendingTypeSuggestion" ])
        pending_type_suggestion;
    ]
