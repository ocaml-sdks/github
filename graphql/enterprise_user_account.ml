(** The object type [EnterpriseUserAccount].

An account for a user who is an admin of an enterprise or a member of an enterprise through one or more organizations. *)

open Graphql_select

type t = Types.enterprise_user_account

(** A URL pointing to the enterprise user account's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The enterprise in which this user account exists. *)
let enterprise (sel : ('a, Types.enterprise) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "enterprise" "Enterprise" Field.(non_null named) sel

(** A list of Enterprise Server installations this user is a member of.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for installations returned from the connection.}
 {- [role]: The role of the user in the installation.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let enterprise_installations ?query ?order_by ?role ?after ?before ?first ?last
    (sel :
      ( 'a,
        Types.enterprise_server_installation_membership_connection )
      Selection.t) : ('a, t) Selection.t =
  Field.obj "enterpriseInstallations"
    "EnterpriseServerInstallationMembershipConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "EnterpriseServerInstallationOrder" Input.jsont
          (order_by : Types.enterprise_server_installation_order option);
        Field.opt "role" "EnterpriseUserAccountMembershipRole"
          Enterprise_user_account_membership_role.jsont role;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the EnterpriseUserAccount object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** An identifier for the enterprise user account, a login or email address *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** The name of the enterprise user account *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** A list of enterprise organizations this user is a member of.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for organizations returned from the connection.}
 {- [role]: The role of the user in the enterprise organization.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let organizations ?query ?order_by ?role ?after ?before ?first ?last
    (sel :
      ('a, Types.enterprise_organization_membership_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "organizations" "EnterpriseOrganizationMembershipConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
        Field.opt "role" "EnterpriseUserAccountMembershipRole"
          Enterprise_user_account_membership_role.jsont role;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The HTTP path for this user. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this user. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** The user within the enterprise. *)
let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "user" "User" Field.named sel

(** [enterprise_installations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for installations returned from the connection.}
 {- [role]: The role of the user in the installation.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let enterprise_installations_paged ?query ?order_by ?role ?after ?first
    (sel : ('a, Types.enterprise_server_installation) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseUserAccount"
    (fun after ->
      enterprise_installations ?query ?order_by ?role ?after ?first
        (Connection.page sel))
    after

(** [organizations] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [query]: The search string to look for.}
 {- [order_by]: Ordering options for organizations returned from the connection.}
 {- [role]: The role of the user in the enterprise organization.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let organizations_paged ?query ?order_by ?role ?after ?first
    (sel : ('a, Types.organization) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseUserAccount"
    (fun after ->
      organizations ?query ?order_by ?role ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseUserAccount] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseUserAccount" sel ids
