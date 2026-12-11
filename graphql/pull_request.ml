(** The object type [PullRequest].

A repository pull request. *)

open Graphql_select

type t = Types.pull_request

(** Reason that the conversation was locked. *)
let active_lock_reason : (Types.lock_reason option, t) Selection.t =
  Field.scalar "activeLockReason" "LockReason" Field.named Lock_reason.jsont

(** The number of additions in this pull request. *)
let additions : (int, t) Selection.t =
  Field.scalar "additions" "Int" Field.(non_null named) Scalar.small_int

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

(** Returns the auto-merge request object if one exists for this pull request.

{ul
 {- [include_stack]: Return the stack auto-merge request covering this pull request.}} *)
let auto_merge_request ?include_stack
    (sel : ('a, Types.auto_merge_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "autoMergeRequest" "AutoMergeRequest" Field.named
    ~args:[ Field.opt "includeStack" "Boolean" Jsont.bool include_stack ]
    sel

(** Identifies the base Ref associated with the pull request. *)
let base_ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "baseRef" "Ref" Field.named sel

(** Identifies the name of the base Ref associated with the pull request, even if the ref has been deleted. *)
let base_ref_name : (string, t) Selection.t =
  Field.scalar "baseRefName" "String" Field.(non_null named) Jsont.string

(** Identifies the oid of the base ref associated with the pull request, even if the ref has been deleted. *)
let base_ref_oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "baseRefOid" "GitObjectID"
    Field.(non_null named)
    Git_object_id.jsont

(** The repository associated with this pull request's base Ref. *)
let base_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "baseRepository" "Repository" Field.named sel

(** The body as Markdown. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The body rendered to HTML. *)
let body_html : (Types.html, t) Selection.t =
  Field.scalar "bodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The body rendered to text. *)
let body_text : (string, t) Selection.t =
  Field.scalar "bodyText" "String" Field.(non_null named) Jsont.string

(** Whether or not the pull request is rebaseable. *)
let can_be_rebased : (bool, t) Selection.t =
  Field.scalar "canBeRebased" "Boolean" Field.(non_null named) Jsont.bool

(** The number of changed files in this pull request. *)
let changed_files : (int, t) Selection.t =
  Field.scalar "changedFiles" "Int" Field.(non_null named) Scalar.small_int

(** The HTTP path for the checks of this pull request. *)
let checks_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "checksResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the checks of this pull request. *)
let checks_url : (Types.uri, t) Selection.t =
  Field.scalar "checksUrl" "URI" Field.(non_null named) Uri.jsont

(** [true] if the pull request is closed *)
let closed : (bool, t) Selection.t =
  Field.scalar "closed" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was closed. *)
let closed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "closedAt" "DateTime" Field.named Scalar.date_time

(** List of issues that may be closed by this pull request

{ul
 {- [user_linked_only]: Return only manually linked Issues}
 {- [exclude_user_linked]: Exclude manually linked Issues}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for issues returned from the connection}} *)
let closing_issues_references ?user_linked_only ?exclude_user_linked ?after
    ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "closingIssuesReferences" "IssueConnection" Field.named
    ~args:
      [
        Field.opt "userLinkedOnly" "Boolean" Jsont.bool user_linked_only;
        Field.opt "excludeUserLinked" "Boolean" Jsont.bool exclude_user_linked;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
      ]
    sel

(** A list of comments associated with the pull request.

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

(** A list of commits present in this pull request's head branch not present in the base branch.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let commits ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_commit_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "commits" "PullRequestCommitConnection"
    Field.(non_null named)
    ~args:
      [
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

include (
  struct
    let database_id : (int64 option, t) Selection.t =
      Field.scalar "databaseId" "Int" Field.named Scalar.int
  end :
    sig
      val database_id : (int64 option, t) Selection.t
      [@@ocaml.deprecated
        "`databaseId` will be removed because it does not support 64-bit \
         signed integer identifiers. Use `fullDatabaseId` instead. Removal on \
         2024-07-01 UTC."]
      (** Identifies the primary key from the database. *)
    end)

(** The number of deletions in this pull request. *)
let deletions : (int, t) Selection.t =
  Field.scalar "deletions" "Int" Field.(non_null named) Scalar.small_int

(** The actor who edited this pull request's body. *)
let editor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "editor" "Actor" Field.named sel

(** Lists the files changed within this pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let files ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_changed_file_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "files" "PullRequestChangedFileConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** Identifies the head Ref associated with the pull request. *)
let head_ref (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "headRef" "Ref" Field.named sel

(** Identifies the name of the head Ref associated with the pull request, even if the ref has been deleted. *)
let head_ref_name : (string, t) Selection.t =
  Field.scalar "headRefName" "String" Field.(non_null named) Jsont.string

(** Identifies the oid of the head ref associated with the pull request, even if the ref has been deleted. *)
let head_ref_oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "headRefOid" "GitObjectID"
    Field.(non_null named)
    Git_object_id.jsont

(** The repository associated with this pull request's head Ref. *)
let head_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "headRepository" "Repository" Field.named sel

(** The owner of the repository associated with this pull request's head Ref. *)
let head_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "headRepositoryOwner" "RepositoryOwner" Field.named sel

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

(** The Node ID of the PullRequest object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Check if this comment was edited and includes an edit with the creation data *)
let includes_created_edit : (bool, t) Selection.t =
  Field.scalar "includesCreatedEdit" "Boolean" Field.(non_null named) Jsont.bool

(** The head and base repositories are different. *)
let is_cross_repository : (bool, t) Selection.t =
  Field.scalar "isCrossRepository" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the pull request is a draft. *)
let is_draft : (bool, t) Selection.t =
  Field.scalar "isDraft" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether the pull request is in a merge queue *)
let is_in_merge_queue : (bool, t) Selection.t =
  Field.scalar "isInMergeQueue" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether the pull request's base ref has a merge queue enabled. *)
let is_merge_queue_enabled : (bool, t) Selection.t =
  Field.scalar "isMergeQueueEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** Is this pull request read by the viewer *)
let is_read_by_viewer : (bool option, t) Selection.t =
  Field.scalar "isReadByViewer" "Boolean" Field.named Jsont.bool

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

(** A list of latest reviews per user associated with the pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [writers_only]: Only return reviews from user who have write access to the repository}} *)
let latest_opinionated_reviews ?after ?before ?first ?last ?writers_only
    (sel : ('a, Types.pull_request_review_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestOpinionatedReviews" "PullRequestReviewConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "writersOnly" "Boolean" Jsont.bool writers_only;
      ]
    sel

(** A list of latest reviews per user associated with the pull request that are not also pending review.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let latest_reviews ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_review_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestReviews" "PullRequestReviewConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [true] if the pull request is locked *)
let locked : (bool, t) Selection.t =
  Field.scalar "locked" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether maintainers can modify the pull request. *)
let maintainer_can_modify : (bool, t) Selection.t =
  Field.scalar "maintainerCanModify" "Boolean" Field.(non_null named) Jsont.bool

(** The commit that was created when this pull request was merged. *)
let merge_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeCommit" "Commit" Field.named sel

(** The merge queue for the pull request's base branch *)
let merge_queue (sel : ('a, Types.merge_queue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeQueue" "MergeQueue" Field.named sel

(** The merge queue entry of the pull request in the base branch's merge queue *)
let merge_queue_entry (sel : ('a, Types.merge_queue_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeQueueEntry" "MergeQueueEntry" Field.named sel

(** Detailed information about the current pull request merge state status. *)
let merge_state_status : (Types.merge_state_status, t) Selection.t =
  Field.scalar "mergeStateStatus" "MergeStateStatus"
    Field.(non_null named)
    Merge_state_status.jsont

(** Whether or not the pull request can be merged based on the existence of merge conflicts. *)
let mergeable : (Types.mergeable_state, t) Selection.t =
  Field.scalar "mergeable" "MergeableState"
    Field.(non_null named)
    Mergeable_state.jsont

(** Whether or not the pull request was merged. *)
let merged : (bool, t) Selection.t =
  Field.scalar "merged" "Boolean" Field.(non_null named) Jsont.bool

(** The date and time that the pull request was merged. *)
let merged_at : (Ptime.t option, t) Selection.t =
  Field.scalar "mergedAt" "DateTime" Field.named Scalar.date_time

(** The actor who merged the pull request. *)
let merged_by (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "mergedBy" "Actor" Field.named sel

(** Identifies the milestone associated with the pull request. *)
let milestone (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "milestone" "Milestone" Field.named sel

(** Identifies the pull request number. *)
let number : (int, t) Selection.t =
  Field.scalar "number" "Int" Field.(non_null named) Scalar.small_int

(** A list of Users that are participating in the Pull Request conversation.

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

(** The permalink to the pull request. *)
let permalink : (Types.uri, t) Selection.t =
  Field.scalar "permalink" "URI" Field.(non_null named) Uri.jsont

(** The commit that GitHub automatically generated to test if this pull request could be merged. This field will not return a value if the pull request is merged, or if the test merge commit is still being generated. See the [mergeable] field for more details on the mergeability of the pull request. *)
let potential_merge_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "potentialMergeCommit" "Commit" Field.named sel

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
      (** List of project cards associated with this pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [archived_states]: A list of archived states to filter the cards by}} *)
    end)

(** List of project items associated with this pull request.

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

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this pull request. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP path for reverting this pull request. *)
let revert_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "revertResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for reverting this pull request. *)
let revert_url : (Types.uri, t) Selection.t =
  Field.scalar "revertUrl" "URI" Field.(non_null named) Uri.jsont

(** The current status of this pull request with respect to code review. *)
let review_decision : (Types.pull_request_review_decision option, t) Selection.t
    =
  Field.scalar "reviewDecision" "PullRequestReviewDecision" Field.named
    Pull_request_review_decision.jsont

(** A list of review requests associated with the pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let review_requests ?after ?before ?first ?last
    (sel : ('a, Types.review_request_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "reviewRequests" "ReviewRequestConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The list of all review threads for this pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let review_threads ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_review_thread_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "reviewThreads" "PullRequestReviewThreadConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of reviews associated with the pull request.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [states]: A list of states to filter the reviews.}
 {- [author]: Filter by author of the review.}} *)
let reviews ?after ?before ?first ?last ?states ?author
    (sel : ('a, Types.pull_request_review_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "reviews" "PullRequestReviewConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "states" "[PullRequestReviewState!]"
          (Jsont.list Pull_request_review_state.jsont)
          states;
        Field.opt "author" "String" Jsont.string author;
      ]
    sel

(** The stack this Pull Request belongs to, or null if it is not part of a stack *)
let stack (sel : ('a, Types.pull_request_stack) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "stack" "PullRequestStack" Field.named sel

(** The stack entry for this Pull Request, or null if it is not part of a stack *)
let stack_entry (sel : ('a, Types.pull_request_stack_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "stackEntry" "PullRequestStackEntry" Field.named sel

(** Identifies the state of the pull request. *)
let state : (Types.pull_request_state, t) Selection.t =
  Field.scalar "state" "PullRequestState"
    Field.(non_null named)
    Pull_request_state.jsont

(** Check and Status rollup information for the PR's head ref. *)
let status_check_rollup (sel : ('a, Types.status_check_rollup) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "statusCheckRollup" "StatusCheckRollup" Field.named sel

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

(** Reviewer actor suggestions based on commit history, past review comments, and integrations.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: Search actors with query on user name and login.}} *)
let suggested_reviewer_actors ?after ?before ?first ?last ?query
    (sel : ('a, Types.suggested_reviewer_actor_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "suggestedReviewerActors" "SuggestedReviewerActorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** A list of reviewer suggestions based on commit history and past review comments. *)
let suggested_reviewers (sel : ('a, Types.suggested_reviewer) Selection.t) :
    ('a option list, t) Selection.t =
  Field.obj "suggestedReviewers" "SuggestedReviewer"
    Field.(non_null (list named))
    sel

include (
  struct
    let timeline ?since ?after ?before ?first ?last
        (sel : ('a, Types.pull_request_timeline_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "timeline" "PullRequestTimelineConnection"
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
        ('a, Types.pull_request_timeline_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "`timeline` will be removed Use PullRequest.timelineItems instead. \
         Removal on 2020-10-01 UTC."]
      (** A list of events, comments, commits, etc. associated with the pull request.

{ul
 {- [since]: Allows filtering timeline events by a [since] timestamp.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** A list of events, comments, commits, etc. associated with the pull request.

{ul
 {- [since]: Filter timeline items by a [since] timestamp.}
 {- [skip]: Skips the first {e n} elements in the list.}
 {- [item_types]: Filter timeline items by type.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let timeline_items ?since ?skip ?item_types ?after ?before ?first ?last
    (sel : ('a, Types.pull_request_timeline_items_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "timelineItems" "PullRequestTimelineItemsConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "since" "DateTime" Scalar.date_time since;
        Field.opt "skip" "Int" Scalar.small_int skip;
        Field.opt "itemTypes" "[PullRequestTimelineItemsItemType!]"
          (Jsont.list Pull_request_timeline_items_item_type.jsont)
          item_types;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the pull request title. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** Identifies the pull request title rendered to HTML. *)
let title_html : (Types.html, t) Selection.t =
  Field.scalar "titleHTML" "HTML" Field.(non_null named) Html.jsont

(** Returns a count of how many comments this pull request has received. *)
let total_comments_count : (int option, t) Selection.t =
  Field.scalar "totalCommentsCount" "Int" Field.named Scalar.small_int

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this pull request. *)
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

(** Whether or not the viewer can apply suggestion. *)
let viewer_can_apply_suggestion : (bool, t) Selection.t =
  Field.scalar "viewerCanApplySuggestion" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates if the viewer can edit assignees for this object. *)
let viewer_can_assign : (bool, t) Selection.t =
  Field.scalar "viewerCanAssign" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be closed by the viewer. *)
let viewer_can_close : (bool, t) Selection.t =
  Field.scalar "viewerCanClose" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the viewer can restore the deleted head ref. *)
let viewer_can_delete_head_ref : (bool, t) Selection.t =
  Field.scalar "viewerCanDeleteHeadRef" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether or not the viewer can disable auto-merge

{ul
 {- [include_stack]: Check permission to disable the stack auto-merge request covering this pull request.}} *)
let viewer_can_disable_auto_merge ?include_stack () : (bool, t) Selection.t =
  Field.scalar "viewerCanDisableAutoMerge" "Boolean"
    Field.(non_null named)
    ~args:[ Field.opt "includeStack" "Boolean" Jsont.bool include_stack ]
    Jsont.bool

(** Can the viewer edit files within this pull request. *)
let viewer_can_edit_files : (bool, t) Selection.t =
  Field.scalar "viewerCanEditFiles" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the viewer can enable auto-merge

{ul
 {- [include_stack]: Check permission to request stacked auto-merge from this pull request. The client evaluates stack-wide blockers and readiness.}} *)
let viewer_can_enable_auto_merge ?include_stack () : (bool, t) Selection.t =
  Field.scalar "viewerCanEnableAutoMerge" "Boolean"
    Field.(non_null named)
    ~args:[ Field.opt "includeStack" "Boolean" Jsont.bool include_stack ]
    Jsont.bool

(** Indicates if the viewer can edit labels for this object. *)
let viewer_can_label : (bool, t) Selection.t =
  Field.scalar "viewerCanLabel" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether the viewer can bypass branch protections and merge the pull request immediately *)
let viewer_can_merge_as_admin : (bool, t) Selection.t =
  Field.scalar "viewerCanMergeAsAdmin" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the object can be reopened by the viewer. *)
let viewer_can_reopen : (bool, t) Selection.t =
  Field.scalar "viewerCanReopen" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the viewer is able to change their subscription status for the repository. *)
let viewer_can_subscribe : (bool, t) Selection.t =
  Field.scalar "viewerCanSubscribe" "Boolean" Field.(non_null named) Jsont.bool

(** Check if the current viewer can update this object. *)
let viewer_can_update : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdate" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the viewer can update the head ref of this PR, by merging or rebasing the base ref. If the head ref is up to date or unable to be updated by this user, this will return false. *)
let viewer_can_update_branch : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdateBranch" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Reasons why the current viewer can not update this comment. *)
let viewer_cannot_update_reasons :
    (Types.comment_cannot_update_reason list, t) Selection.t =
  Field.scalar "viewerCannotUpdateReasons" "CommentCannotUpdateReason"
    Field.(non_null (list (non_null named)))
    Comment_cannot_update_reason.jsont

(** Did the viewer author this comment. *)
let viewer_did_author : (bool, t) Selection.t =
  Field.scalar "viewerDidAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** The latest review given from the viewer. *)
let viewer_latest_review (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "viewerLatestReview" "PullRequestReview" Field.named sel

(** The person who has requested the viewer for review on this pull request. *)
let viewer_latest_review_request (sel : ('a, Types.review_request) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "viewerLatestReviewRequest" "ReviewRequest" Field.named sel

(** The merge body text for the viewer and method.

{ul
 {- [merge_type]: The merge method for the message.}} *)
let viewer_merge_body_text ?merge_type () : (string, t) Selection.t =
  Field.scalar "viewerMergeBodyText" "String"
    Field.(non_null named)
    ~args:
      [
        Field.opt "mergeType" "PullRequestMergeMethod"
          Pull_request_merge_method.jsont merge_type;
      ]
    Jsont.string

(** The merge headline text for the viewer and method.

{ul
 {- [merge_type]: The merge method for the message.}} *)
let viewer_merge_headline_text ?merge_type () : (string, t) Selection.t =
  Field.scalar "viewerMergeHeadlineText" "String"
    Field.(non_null named)
    ~args:
      [
        Field.opt "mergeType" "PullRequestMergeMethod"
          Pull_request_merge_method.jsont merge_type;
      ]
    Jsont.string

(** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
let viewer_subscription : (Types.subscription_state option, t) Selection.t =
  Field.scalar "viewerSubscription" "SubscriptionState" Field.named
    Subscription_state.jsont

(** [assigned_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assigned_actors_paged ?after ?first (sel : ('a, Types.assignee) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> assigned_actors ?after ?first (Connection.page sel))
    after

(** [assignees] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assignees_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> assignees ?after ?first (Connection.page sel))
    after

(** [closing_issues_references] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [user_linked_only]: Return only manually linked Issues}
 {- [exclude_user_linked]: Exclude manually linked Issues}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issues returned from the connection}} *)
let closing_issues_references_paged ?user_linked_only ?exclude_user_linked
    ?after ?first ?order_by (sel : ('a, Types.issue) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty
        (closing_issues_references ?user_linked_only ?exclude_user_linked ?after
           ?first ?order_by (Connection.page sel)))
    after

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for issue comments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?order_by ?after ?first
    (sel : ('a, Types.issue_comment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> comments ?order_by ?after ?first (Connection.page sel))
    after

(** [commits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let commits_paged ?after ?first
    (sel : ('a, Types.pull_request_commit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> commits ?after ?first (Connection.page sel))
    after

(** [files] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let files_paged ?after ?first
    (sel : ('a, Types.pull_request_changed_file) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty (files ?after ?first (Connection.page sel)))
    after

(** [labels] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let labels_paged ?order_by ?after ?first (sel : ('a, Types.label) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty (labels ?order_by ?after ?first (Connection.page sel)))
    after

(** [latest_opinionated_reviews] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [writers_only]: Only return reviews from user who have write access to the repository}} *)
let latest_opinionated_reviews_paged ?after ?first ?writers_only
    (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty
        (latest_opinionated_reviews ?after ?first ?writers_only
           (Connection.page sel)))
    after

(** [latest_reviews] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let latest_reviews_paged ?after ?first
    (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty (latest_reviews ?after ?first (Connection.page sel)))
    after

(** [participants] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let participants_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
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
  Page.field ~typename:"PullRequest"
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
  Page.field ~typename:"PullRequest"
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
  Page.field ~typename:"PullRequest"
    (fun after ->
      reactions ?after ?first ?content ?order_by (Connection.page sel))
    after

(** [review_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let review_requests_paged ?after ?first
    (sel : ('a, Types.review_request) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty (review_requests ?after ?first (Connection.page sel)))
    after

(** [review_threads] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let review_threads_paged ?after ?first
    (sel : ('a, Types.pull_request_review_thread) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> review_threads ?after ?first (Connection.page sel))
    after

(** [reviews] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [states]: A list of states to filter the reviews.}
 {- [author]: Filter by author of the review.}} *)
let reviews_paged ?after ?first ?states ?author
    (sel : ('a, Types.pull_request_review) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty
        (reviews ?after ?first ?states ?author (Connection.page sel)))
    after

(** [suggested_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: If provided, searches users by login or profile name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let suggested_actors_paged ?query ?after ?first
    (sel : ('a, Types.assignee) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after -> suggested_actors ?query ?after ?first (Connection.page sel))
    after

(** [suggested_reviewer_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: Search actors with query on user name and login.}} *)
let suggested_reviewer_actors_paged ?after ?first ?query
    (sel : ('a, Types.suggested_reviewer_actor) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      suggested_reviewer_actors ?after ?first ?query (Connection.page sel))
    after

(** [timeline_items] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [since]: Filter timeline items by a [since] timestamp.}
 {- [skip]: Skips the first {e n} elements in the list.}
 {- [item_types]: Filter timeline items by type.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let timeline_items_paged ?since ?skip ?item_types ?after ?first
    (sel : ('a, Types.pull_request_timeline_items) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      timeline_items ?since ?skip ?item_types ?after ?first
        (Connection.page sel))
    after

(** [user_content_edits] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_content_edits_paged ?after ?first
    (sel : ('a, Types.user_content_edit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"PullRequest"
    (fun after ->
      Connection.or_empty
        (user_content_edits ?after ?first (Connection.page sel)))
    after

(** [lookup sel ids] is [sel] on the objects of type [PullRequest] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"PullRequest" sel ids
