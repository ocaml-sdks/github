(** The object type [EnterpriseTeam].

A team that belongs to an enterprise and can be assigned to multiple organizations. *)

open Graphql_select

type t = Types.enterprise_team

(** Organizations this team is assigned to.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for organizations returned from the connection.}} *)
let assigned_organizations ?after ?before ?first ?last ?order_by
    (sel :
      ('a, Types.enterprise_team_assigned_organization_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "assignedOrganizations"
    "EnterpriseTeamAssignedOrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "EnterpriseTeamOrganizationOrder" Input.jsont
          (order_by : Types.enterprise_team_organization_order option);
      ]
    sel

(** The human-readable, unique identifier for the enterprise and team. *)
let combined_slug : (string, t) Selection.t =
  Field.scalar "combinedSlug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The description of the team. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The enterprise this team belongs to. *)
let enterprise (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "enterprise" "Enterprise" Field.named sel

(** A list of users who are members of this enterprise team.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: The search string to look for.}
 {- [order_by]: Order for the connection.}} *)
let enterprise_team_members ?after ?before ?first ?last ?query ?order_by
    (sel : ('a, Types.enterprise_team_member_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "enterpriseTeamMembers" "EnterpriseTeamMemberConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseTeamMemberOrder" Input.jsont
          (order_by : Types.enterprise_team_member_order option);
      ]
    sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The Node ID of the EnterpriseTeam object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether the viewer is a member of this team. *)
let is_viewer_member : (bool, t) Selection.t =
  Field.scalar "isViewerMember" "Boolean" Field.(non_null named) Jsont.bool

(** The name of the team. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Whether the team will receive notifications when mentioned. *)
let notification_setting : (Types.team_notification_setting, t) Selection.t =
  Field.scalar "notificationSetting" "TeamNotificationSetting"
    Field.(non_null named)
    Team_notification_setting.jsont

(** How this team selects its associated organizations. *)
let organization_selection_type :
    (Types.enterprise_team_organization_selection_type, t) Selection.t =
  Field.scalar "organizationSelectionType"
    "EnterpriseTeamOrganizationSelectionType"
    Field.(non_null named)
    Enterprise_team_organization_selection_type.jsont

(** The level of privacy the team has. *)
let privacy : (Types.team_privacy, t) Selection.t =
  Field.scalar "privacy" "TeamPrivacy" Field.(non_null named) Team_privacy.jsont

(** The slug corresponding to the team. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Whether the viewer can administer this team. *)
let viewer_can_administer : (bool, t) Selection.t =
  Field.scalar "viewerCanAdminister" "Boolean" Field.(non_null named) Jsont.bool

(** [assigned_organizations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for organizations returned from the connection.}} *)
let assigned_organizations_paged ?after ?first ?order_by
    (sel : ('a, Types.organization) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseTeam"
    (fun after ->
      assigned_organizations ?after ?first ?order_by (Connection.page sel))
    after

(** [enterprise_team_members] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: The search string to look for.}
 {- [order_by]: Order for the connection.}} *)
let enterprise_team_members_paged ?after ?first ?query ?order_by
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseTeam"
    (fun after ->
      enterprise_team_members ?after ?first ?query ?order_by
        (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseTeam] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseTeam" sel ids
