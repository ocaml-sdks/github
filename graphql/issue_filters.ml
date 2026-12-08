(** The input object [IssueFilters].

Ways in which to filter lists of issues. *)

open Graphql_select

type t = Types.issue_filters

(** [make ()] is the input object with the fields given.

{ul
 {- [assignee]: List issues assigned to given name. Pass in [null] for issues with no assigned user, and [*] for issues assigned to any user.}
 {- [created_by]: List issues created by given name.}
 {- [labels]: List issues where the list of label names exist on the issue.}
 {- [mentioned]: List issues where the given name is mentioned in the issue.}
 {- [milestone]: List issues by given milestone argument. If an string representation of an integer is passed, it should refer to a milestone by its database ID. Pass in [null] for issues with no milestone, and [*] for issues that are assigned to any milestone.}
 {- [milestone_number]: List issues by given milestone argument. If an string representation of an integer is passed, it should refer to a milestone by its number field. Pass in [null] for issues with no milestone, and [*] for issues that are assigned to any milestone.}
 {- [since]: List issues that have been updated at or after the given date.}
 {- [states]: List issues filtered by the list of states given.}
 {- [type_]: List issues filtered by the type given, only supported by searches on repositories.}
 {- [issue_field_values]: List issues where each supplied issue field value filter matches.}
 {- [viewer_subscribed]: List issues subscribed to by viewer.}} *)
let make ?assignee ?created_by ?labels ?mentioned ?milestone ?milestone_number
    ?since ?states ?type_ ?issue_field_values ?viewer_subscribed () : t =
  Input.make
    [
      Input.opt "assignee" Jsont.string assignee;
      Input.opt "createdBy" Jsont.string created_by;
      Input.opt "labels" (Jsont.list Jsont.string) labels;
      Input.opt "mentioned" Jsont.string mentioned;
      Input.opt "milestone" Jsont.string milestone;
      Input.opt "milestoneNumber" Jsont.string milestone_number;
      Input.opt "since" Scalar.date_time since;
      Input.opt "states" (Jsont.list Issue_state.jsont) states;
      Input.opt "type" Jsont.string type_;
      Input.opt "issueFieldValues" (Jsont.list Input.jsont)
        (issue_field_values : Types.issue_field_value_filter list option);
      Input.opt "viewerSubscribed" Jsont.bool viewer_subscribed;
    ]

(** [clear_assignee t] is [t] with [assignee] set to [null]. *)
let clear_assignee (t : t) : t = Input.clear "assignee" t

(** [clear_created_by t] is [t] with [createdBy] set to [null]. *)
let clear_created_by (t : t) : t = Input.clear "createdBy" t

(** [clear_labels t] is [t] with [labels] set to [null]. *)
let clear_labels (t : t) : t = Input.clear "labels" t

(** [clear_mentioned t] is [t] with [mentioned] set to [null]. *)
let clear_mentioned (t : t) : t = Input.clear "mentioned" t

(** [clear_milestone t] is [t] with [milestone] set to [null]. *)
let clear_milestone (t : t) : t = Input.clear "milestone" t

(** [clear_milestone_number t] is [t] with [milestoneNumber] set to [null]. *)
let clear_milestone_number (t : t) : t = Input.clear "milestoneNumber" t

(** [clear_since t] is [t] with [since] set to [null]. *)
let clear_since (t : t) : t = Input.clear "since" t

(** [clear_states t] is [t] with [states] set to [null]. *)
let clear_states (t : t) : t = Input.clear "states" t

(** [clear_type_ t] is [t] with [type] set to [null]. *)
let clear_type_ (t : t) : t = Input.clear "type" t

(** [clear_issue_field_values t] is [t] with [issueFieldValues] set to [null]. *)
let clear_issue_field_values (t : t) : t = Input.clear "issueFieldValues" t

(** [clear_viewer_subscribed t] is [t] with [viewerSubscribed] set to [null]. *)
let clear_viewer_subscribed (t : t) : t = Input.clear "viewerSubscribed" t
