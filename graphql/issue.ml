(** The object type [Issue].

An Issue is a place to discuss ideas, enhancements, tasks, and bugs for a project. *)

open Graphql_select

type t = Types.issue

(** Reason that the conversation was locked. *)
let active_lock_reason : (Types.lock_reason option, t) Selection.t =
  Field.scalar "activeLockReason" "LockReason" Field.named Lock_reason.jsont

(** A list of actors assigned to this object.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let assigned_actors ?after ?before ?first ?last
    (sel : ('a, Types.assignee_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "assignedActors" "AssigneeConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of Users assigned to this object.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let assignees ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "assignees" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The actor who authored the comment. *)
let author (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "Actor" Field.named sel

(** Author's association with the subject of the comment. *)
let author_association : (Types.comment_author_association, t) Selection.t =
  Field.scalar "authorAssociation" "CommentAuthorAssociation"
    Field.(non_null named)
    Comment_author_association.jsont

(** A list of issues that are blocking this issue.

{ul
 {- [order_by]: Ordering options for dependencies}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let blocked_by ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "blockedBy" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueDependencyOrder" Input.jsont
          (order_by : Types.issue_dependency_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of issues that this issue is blocking.

{ul
 {- [order_by]: Ordering options for dependencies}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let blocking ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "blocking" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueDependencyOrder" Input.jsont
          (order_by : Types.issue_dependency_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the body of the issue. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The http path for this issue body *)
let body_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "bodyResourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the body of the issue rendered to text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** The http URL for this issue body *)
let body_url : (Types.uri, t) Selection.t =
  Field.scalar "bodyUrl" "URI" Field.(non_null named) Uri.jsont

(** Indicates if the object is closed (definition of closed may depend on type) *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** List of open pull requests referenced from this issue

{ul
 {- [include_closed_prs]: Include closed PRs in results}
 {- [order_by_state]: Return results ordered by state}
 {- [user_linked_only]: Return only manually linked PRs}
 {- [exclude_user_linked]: Exclude manually linked PRs}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let closed_by_pull_requests_references ?include_closed_prs ?order_by_state
    ?user_linked_only ?exclude_user_linked ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "closedByPullRequestsReferences" "PullRequestConnection" Field.named
    ~args:
      [
        Field.opt "includeClosedPrs" "Boolean" Jsont.bool include_closed_prs;
        Field.opt "orderByState" "Boolean" Jsont.bool order_by_state;
        Field.opt "userLinkedOnly" "Boolean" Jsont.bool user_linked_only;
        Field.opt "excludeUserLinked" "Boolean" Jsont.bool exclude_user_linked;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of comments associated with the Issue.

{ul
 {- [order_by]: Ordering options for issue comments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let comments ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "IssueCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueCommentOrder" Input.jsont
          (order_by : Types.issue_comment_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Check if this comment was created via an email reply. *)
let created_via_email : (bool, t) Selection.t =
  Field.scalar "createdViaEmail" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** A reference to the original issue that this issue has been marked as a duplicate of. *)
let duplicate_of (sel : ('a, Types.issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "duplicateOf" "Issue" Field.named sel

(** The actor who edited the comment. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The hovercard information for this issue

{ul
 {- [include_notification_contexts]: Whether or not to include notification contexts}} *)
let hovercard ?include_notification_contexts
    (sel : ('a, Types.hovercard) Selection.t) : ('a, t) Selection.t =
  Field.obj "hovercard" "Hovercard"
    Field.(non_null named)
    ~args:
      [
        Field.opt "includeNotificationContexts" "Boolean" Jsont.bool
          include_notification_contexts;
      ]
    sel

(** The Node ID of the Issue object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether or not this issue is currently pinned to the repository issues list *)
let is_pinned : (bool option, t) Selection.t =
  Field.scalar "isPinned" "Boolean" Field.named Jsont.bool

(** Is this issue read by the viewer *)
let is_read_by_viewer : (bool option, t) Selection.t =
  Field.scalar "isReadByViewer" "Boolean" Field.named Jsont.bool

(** Summary of the state of an issue's dependencies *)
let issue_dependencies_summary
    (sel : ('a, Types.issue_dependencies_summary) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "issueDependenciesSummary" "IssueDependenciesSummary"
    Field.(non_null named)
    sel

(** Fields that are set on this issue

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let issue_field_values ?after ?before ?first ?last
    (sel : ('a, Types.issue_field_value_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueFieldValues" "IssueFieldValueConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The issue type for this Issue *)
let issue_type (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueType" "IssueType" Field.named sel

(** A list of labels associated with the object.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let labels ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.label_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "labels" "LabelConnection" Field.named
    ~args:
      [
        Field.opt "orderBy" "LabelOrder" Input.jsont
          (order_by : Types.label_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The moment the editor made the last edit *)
let last_edited_at : (Ptime.t option, t) Selection.t =
  Field.scalar "lastEditedAt" "DateTime" Field.named Scalar.date_time

(** Branches linked to this issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let linked_branches ?after ?before ?first ?last
    (sel : ('a, Types.linked_branch_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "linkedBranches" "LinkedBranchConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [true] if the object is locked *)
let locked : (bool, t) Selection.t =
  Field.scalar "locked" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the milestone associated with the issue. *)
let milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "milestone" "Milestone" Field.named sel

(** Identifies the issue number. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** The parent entity of the issue. *)
let parent (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t =
  Field.obj "parent" "Issue" Field.named sel

(** A list of Users that are participating in the Issue conversation.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let participants ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "participants" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** All pending suggestions on this issue. *)
let pending_suggestions (sel : ('a, Types.pending_issue_suggestion) Selection.t)
    : ('a list option, t) Selection.t =
  Field.obj "pendingSuggestions" "PendingIssueSuggestion"
    Field.(list (non_null named))
    sel

(** The pinned comment for this issue. *)
let pinned_issue_comment (sel : ('a, Types.pinned_issue_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pinnedIssueComment" "PinnedIssueComment" Field.named sel

include (
  struct
    let project_cards ?after ?before ?first ?last ?archived_states
        (sel : ('a, Types.project_card_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "projectCards" "ProjectCardConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
            Field.opt "archivedStates" "[ProjectCardArchivedState]"
              (Jsont.list Project_card_archived_state.jsont)
              archived_states;
          ]
        sel
  end :
    sig
      val project_cards :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ?archived_states:Types.project_card_archived_state list ->
        ('a, Types.project_card_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** List of project cards associated with this issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [archived_states]: A list of archived states to filter the cards by}} *)
    end)

(** List of project items associated with this issue.

{ul
 {- [include_archived]: Include archived items.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let project_items ?include_archived ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_item_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectItems" "ProjectV2ItemConnection" Field.named
    ~args:
      [
        Field.opt "includeArchived" "Boolean" Jsont.bool include_archived;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Find a project by number.

{ul
 {- [number]: The project number.}} *)
let project_v2 ~number (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectV2" "ProjectV2" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** A list of projects under the owner.

{ul
 {- [query]: A project to search for under the owner.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let projects_v2 ?query ?order_by ?min_permission_level ?after ?before ?first
    ?last (sel : ('a, Types.project_v2_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "ProjectV2Order" Input.jsont
          (order_by : Types.project_v2_order option);
        Field.opt "minPermissionLevel" "ProjectV2PermissionLevel"
          Project_v2_permission_level.jsont min_permission_level;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies when the comment was published at. *)
let published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.named Scalar.date_time

(** A list of reactions grouped by content left on the subject. *)
let reaction_groups (sel : ('a, Types.reaction_group) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "reactionGroups" "ReactionGroup" Field.(list (non_null named)) sel

(** A list of Reactions left on the Issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions ?after ?before ?first ?last ?content ?order_by
    (sel : ('a, Types.reaction_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactions" "ReactionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "content" "ReactionContent" Reaction_content.jsont content;
        Field.opt "orderBy" "ReactionOrder" Input.jsont
          (order_by : Types.reaction_order option);
      ]
    sel

(** A list of issues related to this issue.

{ul
 {- [order_by]: Ordering options for related issues}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let relates_to ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "relatesTo" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueRelatesToOrder" Input.jsont
          (order_by : Types.issue_relates_to_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this issue *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the state of the issue. *)
let state : (Types.issue_state, t) Selection.t =
  Field.scalar "state" "IssueState" Field.(non_null named) Issue_state.jsont

(** Identifies the reason for the issue state.

{ul
 {- [enable_duplicate]: Whether or not to return state reason for duplicates

{b Upcoming Change on 2025-10-01 UTC} {b Description:} [enableDuplicate] will be removed. {b Reason:} The state reason for duplicate issue is now returned by default.}} *)
let state_reason ?enable_duplicate () :
    (Types.issue_state_reason option, t) Selection.t =
  Field.scalar "stateReason" "IssueStateReason" Field.named
    ~args:[ Field.opt "enableDuplicate" "Boolean" Jsont.bool enable_duplicate ]
    Issue_state_reason.jsont

(** The status of this issue, or null when it has none or issue statuses aren't available in the repository. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet. *)
let status (sel : ('a, Types.planning_status) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "status" "PlanningStatus" Field.named sel

(** A list of sub-issues associated with the Issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let sub_issues ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "subIssues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Summary of the state of an issue's sub-issues *)
let sub_issues_summary (sel : ('a, Types.sub_issues_summary) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subIssuesSummary" "SubIssuesSummary" Field.(non_null named) sel

(** A list of suggested actors to assign to this object

{ul
 {- [query]: If provided, searches users by login or profile name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let suggested_actors ?query ?after ?before ?first ?last
    (sel : ('a, Types.assignee_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "suggestedActors" "AssigneeConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

include (
  struct
    let timeline ?since ?after ?before ?first ?last
        (sel : ('a, Types.issue_timeline_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "timeline" "IssueTimelineConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "since" "DateTime" Scalar.date_time since;
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val timeline :
        ?since:Ptime.t ->
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.issue_timeline_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "`timeline` will be removed Use Issue.timelineItems instead. Removal \
         on 2020-10-01 UTC."]
      (** A list of events, comments, commits, etc. associated with the issue.

{ul
 {- [since]: Allows filtering timeline events by a [since] timestamp.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** A list of events, comments, commits, etc. associated with the issue.

{ul
 {- [since]: Filter timeline items by a [since] timestamp.}
 {- [skip]: Skips the first {e n} elements in the list.}
 {- [item_types]: Filter timeline items by type.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let timeline_items ?since ?skip ?item_types ?after ?before ?first ?last
    (sel : ('a, Types.issue_timeline_items_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "timelineItems" "IssueTimelineItemsConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "since" "DateTime" Scalar.date_time since;
        Field.opt "skip" "Int" Scalar.small_int skip;
        Field.opt "itemTypes" "[IssueTimelineItemsItemType!]"
          (Jsont.list Issue_timeline_items_item_type.jsont)
          item_types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the issue title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the issue title rendered to HTML. *)
let title_html : (string, t) Selection.t =
  Field.scalar "titleHTML" "String" Field.(non_null named) Jsont.string

(** A list of issues that track this issue

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let tracked_in_issues ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "trackedInIssues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of issues tracked inside the current issue

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let tracked_issues ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "trackedIssues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The number of tracked issues for this issue

{ul
 {- [states]: Limit the count to tracked issues with the specified states.}} *)
let tracked_issues_count ?states () : (int, t) Selection.t =
  Field.scalar "trackedIssuesCount" "Int"
    Field.(non_null named)
    ~args:
      [
        Field.opt "states" "[TrackedIssueStates]"
          (Jsont.list Tracked_issue_states.jsont)
          states;
      ]
    Scalar.small_int

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this issue *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** A list of edits to this content.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let user_content_edits ?after ?before ?first ?last
    (sel : ('a, Types.user_content_edit_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "userContentEdits" "UserContentEditConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Indicates if the viewer can edit assignees for this object. *)
let viewer_can_assign : (bool, t) Selection.t =
  Field.scalar "viewerCanAssign" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can delete this object. *)
let viewer_can_delete : (bool, t) Selection.t =
  Field.scalar "viewerCanDelete" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the viewer can edit labels for this object. *)
let viewer_can_label : (bool, t) Selection.t =
  Field.scalar "viewerCanLabel" "Boolean" Field.(non_null named) Jsont.bool

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can set fields on the issue. *)
let viewer_can_set_fields : (bool option, t) Selection.t =
  Field.scalar "viewerCanSetFields" "Boolean" Field.named Jsont.bool

(** Indicates if the viewer can edit the milestone of the issue. *)
let viewer_can_set_milestone : (bool, t) Selection.t =
  Field.scalar "viewerCanSetMilestone" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether the viewer can set this issue's status. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet. *)
let viewer_can_set_status : (bool, t) Selection.t =
  Field.scalar "viewerCanSetStatus" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the viewer is able to change their subscription status for the repository. *)
let viewer_can_subscribe : (bool, t) Selection.t =
  Field.scalar "viewerCanSubscribe" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can set the issue type of this issue. *)
let viewer_can_type : (bool option, t) Selection.t =
  Field.scalar "viewerCanType" "Boolean" Field.named Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the viewer has triage-level (or higher) access to update this issue's metadata. Note: this reflects the viewer's base repository role and does not account for individual fine-grained permissions granted via custom repository roles. *)
let viewer_can_update_metadata : (bool option, t) Selection.t =
  Field.scalar "viewerCanUpdateMetadata" "Boolean" Field.named Jsont.bool

(** Reasons why the current viewer can not update this comment. *)
let viewer_cannot_update_reasons :
    (Types.comment_cannot_update_reason list, t) Selection.t =
  Field.scalar "viewerCannotUpdateReasons" "CommentCannotUpdateReason"
    Field.(non_null (list (non_null named)))
    Comment_cannot_update_reason.jsont

(** Did the viewer author this comment. *)
let viewer_did_author : (bool, t) Selection.t =
  Field.scalar "viewerDidAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
let viewer_subscription : (Types.subscription_state option, t) Selection.t =
  Field.scalar "viewerSubscription" "SubscriptionState" Field.named
    Subscription_state.jsont

(** Identifies the viewer's thread subscription form action. *)
let viewer_thread_subscription_form_action :
    (Types.thread_subscription_form_action option, t) Selection.t =
  Field.scalar "viewerThreadSubscriptionFormAction"
    "ThreadSubscriptionFormAction" Field.named
    Thread_subscription_form_action.jsont

(** Identifies the viewer's thread subscription status. *)
let viewer_thread_subscription_status :
    (Types.thread_subscription_state option, t) Selection.t =
  Field.scalar "viewerThreadSubscriptionStatus" "ThreadSubscriptionState"
    Field.named Thread_subscription_state.jsont

(** [assigned_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assigned_actors_paged ?after ?first (sel : ('a, Types.assignee) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> assigned_actors ?after ?first (Connection.page sel))
    after

(** [assignees] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assignees_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> assignees ?after ?first (Connection.page sel))
    after

(** [blocked_by] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for dependencies}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let blocked_by_paged ?order_by ?after ?first
    (sel : ('a, Types.issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> blocked_by ?order_by ?after ?first (Connection.page sel))
    after

(** [blocking] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for dependencies}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let blocking_paged ?order_by ?after ?first (sel : ('a, Types.issue) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> blocking ?order_by ?after ?first (Connection.page sel))
    after

(** [closed_by_pull_requests_references] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [include_closed_prs]: Include closed PRs in results}
 {- [order_by_state]: Return results ordered by state}
 {- [user_linked_only]: Return only manually linked PRs}
 {- [exclude_user_linked]: Exclude manually linked PRs}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let closed_by_pull_requests_references_paged ?include_closed_prs ?order_by_state
    ?user_linked_only ?exclude_user_linked ?after ?first
    (sel : ('a, Types.pull_request) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      Connection.or_empty
        (closed_by_pull_requests_references ?include_closed_prs ?order_by_state
           ?user_linked_only ?exclude_user_linked ?after ?first
           (Connection.page sel)))
    after

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for issue comments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?order_by ?after ?first
    (sel : ('a, Types.issue_comment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> comments ?order_by ?after ?first (Connection.page sel))
    after

(** [issue_field_values] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let issue_field_values_paged ?after ?first
    (sel : ('a, Types.issue_field_value) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      Connection.or_empty
        (issue_field_values ?after ?first (Connection.page sel)))
    after

(** [labels] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let labels_paged ?order_by ?after ?first (sel : ('a, Types.label) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      Connection.or_empty (labels ?order_by ?after ?first (Connection.page sel)))
    after

(** [linked_branches] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let linked_branches_paged ?after ?first
    (sel : ('a, Types.linked_branch) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> linked_branches ?after ?first (Connection.page sel))
    after

(** [participants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let participants_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> participants ?after ?first (Connection.page sel))
    after

(** [project_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [include_archived]: Include archived items.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let project_items_paged ?include_archived ?after ?first
    (sel : ('a, Types.project_v2_item) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Issue"
    (fun after ->
      Connection.or_empty
        (project_items ?include_archived ?after ?first (Connection.page sel)))
    after

(** [projects_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: A project to search for under the owner.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let projects_v2_paged ?query ?order_by ?min_permission_level ?after ?first
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      projects_v2 ?query ?order_by ?min_permission_level ?after ?first
        (Connection.page sel))
    after

(** [reactions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions_paged ?after ?first ?content ?order_by
    (sel : ('a, Types.reaction) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      reactions ?after ?first ?content ?order_by (Connection.page sel))
    after

(** [relates_to] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for related issues}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let relates_to_paged ?order_by ?after ?first
    (sel : ('a, Types.issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> relates_to ?order_by ?after ?first (Connection.page sel))
    after

(** [sub_issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let sub_issues_paged ?after ?first (sel : ('a, Types.issue) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> sub_issues ?after ?first (Connection.page sel))
    after

(** [suggested_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: If provided, searches users by login or profile name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let suggested_actors_paged ?query ?after ?first
    (sel : ('a, Types.assignee) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> suggested_actors ?query ?after ?first (Connection.page sel))
    after

(** [timeline_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [since]: Filter timeline items by a [since] timestamp.}
 {- [skip]: Skips the first {e n} elements in the list.}
 {- [item_types]: Filter timeline items by type.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let timeline_items_paged ?since ?skip ?item_types ?after ?first
    (sel : ('a, Types.issue_timeline_items) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      timeline_items ?since ?skip ?item_types ?after ?first
        (Connection.page sel))
    after

(** [tracked_in_issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let tracked_in_issues_paged ?after ?first (sel : ('a, Types.issue) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> tracked_in_issues ?after ?first (Connection.page sel))
    after

(** [tracked_issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let tracked_issues_paged ?after ?first (sel : ('a, Types.issue) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after -> tracked_issues ?after ?first (Connection.page sel))
    after

(** [user_content_edits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_content_edits_paged ?after ?first
    (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Issue"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [Issue] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Issue" sel ids
