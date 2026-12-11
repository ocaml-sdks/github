(** The union [ProjectV2ItemFieldValue].

Project field values *)

open Graphql_select

type t = Types.project_v2_item_field_value

(** [on_project_v2_item_field_date_value sel] is [sel] on the objects of type [ProjectV2ItemFieldDateValue], and [None] on the others. *)
let on_project_v2_item_field_date_value
    (sel : ('a, Types.project_v2_item_field_date_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldDateValue" [ "ProjectV2ItemFieldDateValue" ] sel

(** [on_project_v2_item_field_iteration_value sel] is [sel] on the objects of type [ProjectV2ItemFieldIterationValue], and [None] on the others. *)
let on_project_v2_item_field_iteration_value
    (sel : ('a, Types.project_v2_item_field_iteration_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldIterationValue"
    [ "ProjectV2ItemFieldIterationValue" ]
    sel

(** [on_project_v2_item_field_label_value sel] is [sel] on the objects of type [ProjectV2ItemFieldLabelValue], and [None] on the others. *)
let on_project_v2_item_field_label_value
    (sel : ('a, Types.project_v2_item_field_label_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldLabelValue" [ "ProjectV2ItemFieldLabelValue" ] sel

(** [on_project_v2_item_field_milestone_value sel] is [sel] on the objects of type [ProjectV2ItemFieldMilestoneValue], and [None] on the others. *)
let on_project_v2_item_field_milestone_value
    (sel : ('a, Types.project_v2_item_field_milestone_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldMilestoneValue"
    [ "ProjectV2ItemFieldMilestoneValue" ]
    sel

(** [on_project_v2_item_field_multi_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldMultiSelectValue], and [None] on the others. *)
let on_project_v2_item_field_multi_select_value
    (sel : ('a, Types.project_v2_item_field_multi_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldMultiSelectValue"
    [ "ProjectV2ItemFieldMultiSelectValue" ]
    sel

(** [on_project_v2_item_field_number_value sel] is [sel] on the objects of type [ProjectV2ItemFieldNumberValue], and [None] on the others. *)
let on_project_v2_item_field_number_value
    (sel : ('a, Types.project_v2_item_field_number_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldNumberValue"
    [ "ProjectV2ItemFieldNumberValue" ]
    sel

(** [on_project_v2_item_field_pull_request_value sel] is [sel] on the objects of type [ProjectV2ItemFieldPullRequestValue], and [None] on the others. *)
let on_project_v2_item_field_pull_request_value
    (sel : ('a, Types.project_v2_item_field_pull_request_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldPullRequestValue"
    [ "ProjectV2ItemFieldPullRequestValue" ]
    sel

(** [on_project_v2_item_field_repository_value sel] is [sel] on the objects of type [ProjectV2ItemFieldRepositoryValue], and [None] on the others. *)
let on_project_v2_item_field_repository_value
    (sel : ('a, Types.project_v2_item_field_repository_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldRepositoryValue"
    [ "ProjectV2ItemFieldRepositoryValue" ]
    sel

(** [on_project_v2_item_field_reviewer_value sel] is [sel] on the objects of type [ProjectV2ItemFieldReviewerValue], and [None] on the others. *)
let on_project_v2_item_field_reviewer_value
    (sel : ('a, Types.project_v2_item_field_reviewer_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldReviewerValue"
    [ "ProjectV2ItemFieldReviewerValue" ]
    sel

(** [on_project_v2_item_field_single_select_value sel] is [sel] on the objects of type [ProjectV2ItemFieldSingleSelectValue], and [None] on the others. *)
let on_project_v2_item_field_single_select_value
    (sel : ('a, Types.project_v2_item_field_single_select_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldSingleSelectValue"
    [ "ProjectV2ItemFieldSingleSelectValue" ]
    sel

(** [on_project_v2_item_field_text_value sel] is [sel] on the objects of type [ProjectV2ItemFieldTextValue], and [None] on the others. *)
let on_project_v2_item_field_text_value
    (sel : ('a, Types.project_v2_item_field_text_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldTextValue" [ "ProjectV2ItemFieldTextValue" ] sel

(** [on_project_v2_item_field_user_value sel] is [sel] on the objects of type [ProjectV2ItemFieldUserValue], and [None] on the others. *)
let on_project_v2_item_field_user_value
    (sel : ('a, Types.project_v2_item_field_user_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldUserValue" [ "ProjectV2ItemFieldUserValue" ] sel

(** [on_project_v2_item_issue_field_value sel] is [sel] on the objects of type [ProjectV2ItemIssueFieldValue], and [None] on the others. *)
let on_project_v2_item_issue_field_value
    (sel : ('a, Types.project_v2_item_issue_field_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemIssueFieldValue" [ "ProjectV2ItemIssueFieldValue" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "ProjectV2ItemFieldDateValue";
      "ProjectV2ItemFieldIterationValue";
      "ProjectV2ItemFieldMultiSelectValue";
      "ProjectV2ItemFieldNumberValue";
      "ProjectV2ItemFieldSingleSelectValue";
      "ProjectV2ItemFieldTextValue";
    ]
    sel

(** [on_project_v2_item_field_value_common sel] is [sel] on the objects that implement [ProjectV2ItemFieldValueCommon], and [None] on the others. *)
let on_project_v2_item_field_value_common
    (sel : ('a, Types.project_v2_item_field_value_common) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2ItemFieldValueCommon"
    [
      "ProjectV2ItemFieldDateValue";
      "ProjectV2ItemFieldIterationValue";
      "ProjectV2ItemFieldMultiSelectValue";
      "ProjectV2ItemFieldNumberValue";
      "ProjectV2ItemFieldSingleSelectValue";
      "ProjectV2ItemFieldTextValue";
    ]
    sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases
    ?(project_v2_item_field_date_value :
       ('a, Types.project_v2_item_field_date_value) Selection.t option)
    ?(project_v2_item_field_iteration_value :
       ('a, Types.project_v2_item_field_iteration_value) Selection.t option)
    ?(project_v2_item_field_label_value :
       ('a, Types.project_v2_item_field_label_value) Selection.t option)
    ?(project_v2_item_field_milestone_value :
       ('a, Types.project_v2_item_field_milestone_value) Selection.t option)
    ?(project_v2_item_field_multi_select_value :
       ('a, Types.project_v2_item_field_multi_select_value) Selection.t option)
    ?(project_v2_item_field_number_value :
       ('a, Types.project_v2_item_field_number_value) Selection.t option)
    ?(project_v2_item_field_pull_request_value :
       ('a, Types.project_v2_item_field_pull_request_value) Selection.t option)
    ?(project_v2_item_field_repository_value :
       ('a, Types.project_v2_item_field_repository_value) Selection.t option)
    ?(project_v2_item_field_reviewer_value :
       ('a, Types.project_v2_item_field_reviewer_value) Selection.t option)
    ?(project_v2_item_field_single_select_value :
       ('a, Types.project_v2_item_field_single_select_value) Selection.t option)
    ?(project_v2_item_field_text_value :
       ('a, Types.project_v2_item_field_text_value) Selection.t option)
    ?(project_v2_item_field_user_value :
       ('a, Types.project_v2_item_field_user_value) Selection.t option)
    ?(project_v2_item_issue_field_value :
       ('a, Types.project_v2_item_issue_field_value) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map
        (Field.case "ProjectV2ItemFieldDateValue"
           [ "ProjectV2ItemFieldDateValue" ])
        project_v2_item_field_date_value;
      Option.map
        (Field.case "ProjectV2ItemFieldIterationValue"
           [ "ProjectV2ItemFieldIterationValue" ])
        project_v2_item_field_iteration_value;
      Option.map
        (Field.case "ProjectV2ItemFieldLabelValue"
           [ "ProjectV2ItemFieldLabelValue" ])
        project_v2_item_field_label_value;
      Option.map
        (Field.case "ProjectV2ItemFieldMilestoneValue"
           [ "ProjectV2ItemFieldMilestoneValue" ])
        project_v2_item_field_milestone_value;
      Option.map
        (Field.case "ProjectV2ItemFieldMultiSelectValue"
           [ "ProjectV2ItemFieldMultiSelectValue" ])
        project_v2_item_field_multi_select_value;
      Option.map
        (Field.case "ProjectV2ItemFieldNumberValue"
           [ "ProjectV2ItemFieldNumberValue" ])
        project_v2_item_field_number_value;
      Option.map
        (Field.case "ProjectV2ItemFieldPullRequestValue"
           [ "ProjectV2ItemFieldPullRequestValue" ])
        project_v2_item_field_pull_request_value;
      Option.map
        (Field.case "ProjectV2ItemFieldRepositoryValue"
           [ "ProjectV2ItemFieldRepositoryValue" ])
        project_v2_item_field_repository_value;
      Option.map
        (Field.case "ProjectV2ItemFieldReviewerValue"
           [ "ProjectV2ItemFieldReviewerValue" ])
        project_v2_item_field_reviewer_value;
      Option.map
        (Field.case "ProjectV2ItemFieldSingleSelectValue"
           [ "ProjectV2ItemFieldSingleSelectValue" ])
        project_v2_item_field_single_select_value;
      Option.map
        (Field.case "ProjectV2ItemFieldTextValue"
           [ "ProjectV2ItemFieldTextValue" ])
        project_v2_item_field_text_value;
      Option.map
        (Field.case "ProjectV2ItemFieldUserValue"
           [ "ProjectV2ItemFieldUserValue" ])
        project_v2_item_field_user_value;
      Option.map
        (Field.case "ProjectV2ItemIssueFieldValue"
           [ "ProjectV2ItemIssueFieldValue" ])
        project_v2_item_issue_field_value;
    ]
