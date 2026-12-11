(** The object type [Team].

A team of users in an organization. *)

open Graphql_select

type t = Types.team

(** A list of teams that are ancestors of this team.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let ancestors ?after ?before ?first ?last
    (sel : ('a, Types.team_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "ancestors" "TeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A URL pointing to the team's avatar.

{ul
 {- [size]: The size in pixels of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri option, t) Selection.t =
  Field.scalar "avatarUrl" "URI" Field.named
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** List of child teams belonging to this team

{ul
 {- [order_by]: Order for connection}
 {- [user_logins]: User logins to filter by}
 {- [immediate_only]: Whether to list immediate child teams or all descendant child teams.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let child_teams ?order_by ?user_logins ?immediate_only ?after ?before ?first
    ?last (sel : ('a, Types.team_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "childTeams" "TeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "TeamOrder" Input.jsont
          (order_by : Types.team_order option);
        Field.opt "userLogins" "[String!]" (Jsont.list Jsont.string) user_logins;
        Field.opt "immediateOnly" "Boolean" Jsont.bool immediate_only;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The slug corresponding to the organization and team. *)
let combined_slug : (string, t) Selection.t =
  Field.scalar "combinedSlug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The description of the team. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The HTTP path for editing this team *)
let edit_team_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "editTeamResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for editing this team *)
let edit_team_url : (Types.uri, t) Selection.t =
  Field.scalar "editTeamUrl" "URI" Field.(non_null named) Uri.jsont

(** The Node ID of the Team object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of pending invitations for users to this team

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let invitations ?after ?before ?first ?last
    (sel : ('a, Types.organization_invitation_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "invitations" "OrganizationInvitationConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Get the status messages members of this entity have set that are either public or visible only to the organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.user_status_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "memberStatuses" "UserStatusConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "UserStatusOrder" Input.jsont
          (order_by : Types.user_status_order option);
      ]
    sel

(** A list of users who are members of this team.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: The search string to look for.}
 {- [membership]: Filter by membership type}
 {- [role]: Filter by team member role}
 {- [order_by]: Order for the connection.}} *)
let members ?after ?before ?first ?last ?query ?membership ?role ?order_by
    (sel : ('a, Types.team_member_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "members" "TeamMemberConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "membership" "TeamMembershipType" Team_membership_type.jsont
          membership;
        Field.opt "role" "TeamMemberRole" Team_member_role.jsont role;
        Field.opt "orderBy" "TeamMemberOrder" Input.jsont
          (order_by : Types.team_member_order option);
      ]
    sel

(** The HTTP path for the team' members *)
let members_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "membersResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the team' members *)
let members_url : (Types.uri, t) Selection.t =
  Field.scalar "membersUrl" "URI" Field.(non_null named) Uri.jsont

(** The name of the team. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The HTTP path creating a new team *)
let new_team_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "newTeamResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL creating a new team *)
let new_team_url : (Types.uri, t) Selection.t =
  Field.scalar "newTeamUrl" "URI" Field.(non_null named) Uri.jsont

(** The notification setting that the team has set. *)
let notification_setting : (Types.team_notification_setting, t) Selection.t =
  Field.scalar "notificationSetting" "TeamNotificationSetting"
    Field.(non_null named)
    Team_notification_setting.jsont

(** The organization that owns this team. *)
let organization (sel : ('a, Types.organization) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organization" "Organization" Field.(non_null named) sel

(** The parent team of the team. *)
let parent_team (sel : ('a, Types.team) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "parentTeam" "Team" Field.named sel

(** The level of privacy the team has. *)
let privacy : (Types.team_privacy, t) Selection.t =
  Field.scalar "privacy" "TeamPrivacy" Field.(non_null named) Team_privacy.jsont

(** Finds and returns the project according to the provided project number.

{ul
 {- [number]: The Project number.}} *)
let project_v2 ~number (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectV2" "ProjectV2" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** List of projects this team has collaborator access to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: How to order the returned projects.}
 {- [filter_by]: Filtering options for projects returned from this connection}
 {- [query]: The query to search projects by.}
 {- [min_permission_level]: Filter projects based on user role.}} *)
let projects_v2 ?after ?before ?first ?last ?order_by ?filter_by ?query
    ?min_permission_level (sel : ('a, Types.project_v2_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ProjectV2Order" Input.jsont
          (order_by : Types.project_v2_order option);
        Field.opt "filterBy" "ProjectV2Filters" Input.jsont
          (filter_by : Types.project_v2_filters option);
        Field.opt "query" "String" Jsont.string query;
        Field.opt "minPermissionLevel" "ProjectV2PermissionLevel"
          Project_v2_permission_level.jsont min_permission_level;
      ]
    sel

(** A list of repositories this team has access to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: The search string to look for. Repositories will be returned where the name contains your search string.}
 {- [order_by]: Order for the connection.}} *)
let repositories ?after ?before ?first ?last ?query ?order_by
    (sel : ('a, Types.team_repository_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositories" "TeamRepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "TeamRepositoryOrder" Input.jsont
          (order_by : Types.team_repository_order option);
      ]
    sel

(** The HTTP path for this team's repositories *)
let repositories_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "repositoriesResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this team's repositories *)
let repositories_url : (Types.uri, t) Selection.t =
  Field.scalar "repositoriesUrl" "URI" Field.(non_null named) Uri.jsont

(** The HTTP path for this team *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** What algorithm is used for review assignment for this team *)
let review_request_delegation_algorithm :
    (Types.team_review_assignment_algorithm option, t) Selection.t =
  Field.scalar "reviewRequestDelegationAlgorithm"
    "TeamReviewAssignmentAlgorithm" Field.named
    Team_review_assignment_algorithm.jsont

(** True if review assignment is enabled for this team *)
let review_request_delegation_enabled : (bool, t) Selection.t =
  Field.scalar "reviewRequestDelegationEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** How many team members are required for review assignment for this team *)
let review_request_delegation_member_count : (int option, t) Selection.t =
  Field.scalar "reviewRequestDelegationMemberCount" "Int" Field.named
    Scalar.small_int

(** When assigning team members via delegation, whether the entire team should be notified as well. *)
let review_request_delegation_notify_team : (bool, t) Selection.t =
  Field.scalar "reviewRequestDelegationNotifyTeam" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The slug corresponding to the team. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this team's teams *)
let teams_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "teamsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this team's teams *)
let teams_url : (Types.uri, t) Selection.t =
  Field.scalar "teamsUrl" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this team *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Team is adminable by the viewer. *)
let viewer_can_administer : (bool, t) Selection.t =
  Field.scalar "viewerCanAdminister" "Boolean" Field.(non_null named) Jsont.bool

include (
  struct
    let viewer_can_subscribe : (bool, t) Selection.t =
      Field.scalar "viewerCanSubscribe" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val viewer_can_subscribe : (bool, t) Selection.t
      [@@ocaml.deprecated
        "`Team.viewerCanSubscribe` will be removed. Team notifications \
         subscriptions are being deprecated. Removal on 2026-07-01 UTC."]
      (** Check if the viewer is able to change their subscription status for the subscribable entity. *)
    end)

include (
  struct
    let viewer_subscription : (Types.subscription_state option, t) Selection.t =
      Field.scalar "viewerSubscription" "SubscriptionState" Field.named
        Subscription_state.jsont
  end :
    sig
      val viewer_subscription : (Types.subscription_state option, t) Selection.t
      [@@ocaml.deprecated
        "`Team.viewerSubscription` will be removed. Team notifications \
         subscriptions are being deprecated. Removal on 2026-07-01 UTC."]
      (** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
    end)

(** [ancestors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let ancestors_paged ?after ?first (sel : ('a, Types.team) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after -> ancestors ?after ?first (Connection.page sel))
    after

(** [child_teams] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Order for connection}
 {- [user_logins]: User logins to filter by}
 {- [immediate_only]: Whether to list immediate child teams or all descendant child teams.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let child_teams_paged ?order_by ?user_logins ?immediate_only ?after ?first
    (sel : ('a, Types.team) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after ->
      child_teams ?order_by ?user_logins ?immediate_only ?after ?first
        (Connection.page sel))
    after

(** [invitations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let invitations_paged ?after ?first
    (sel : ('a, Types.organization_invitation) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after ->
      Connection.or_empty (invitations ?after ?first (Connection.page sel)))
    after

(** [member_statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses_paged ?after ?first ?order_by
    (sel : ('a, Types.user_status) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after -> member_statuses ?after ?first ?order_by (Connection.page sel))
    after

(** [members] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: The search string to look for.}
 {- [membership]: Filter by membership type}
 {- [role]: Filter by team member role}
 {- [order_by]: Order for the connection.}} *)
let members_paged ?after ?first ?query ?membership ?role ?order_by
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after ->
      members ?after ?first ?query ?membership ?role ?order_by
        (Connection.page sel))
    after

(** [projects_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: How to order the returned projects.}
 {- [filter_by]: Filtering options for projects returned from this connection}
 {- [query]: The query to search projects by.}
 {- [min_permission_level]: Filter projects based on user role.}} *)
let projects_v2_paged ?after ?first ?order_by ?filter_by ?query
    ?min_permission_level (sel : ('a, Types.project_v2) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after ->
      projects_v2 ?after ?first ?order_by ?filter_by ?query
        ?min_permission_level (Connection.page sel))
    after

(** [repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: The search string to look for. Repositories will be returned where the name contains your search string.}
 {- [order_by]: Order for the connection.}} *)
let repositories_paged ?after ?first ?query ?order_by
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Team"
    (fun after ->
      repositories ?after ?first ?query ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Team] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Team" sel ids
