[@@@ocaml.text
"The interface [OauthApplicationAuditEntryData].\n\n\
 Metadata for an audit entry with action oauth_application.*"]

open Graphql_select

type t = Types.oauth_application_audit_entry_data

(** The name of the OAuth application. *)
let oauth_application_name : (string option, t) Selection.t =
  Field.scalar "oauthApplicationName" "String" Field.named Jsont.string

(** The HTTP path for the OAuth application *)
let oauth_application_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "oauthApplicationResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for the OAuth application *)
let oauth_application_url : (Types.uri option, t) Selection.t =
  Field.scalar "oauthApplicationUrl" "URI" Field.named Uri.jsont

(** [on_oauth_application_create_audit_entry sel] is [sel] on the objects of type [OauthApplicationCreateAuditEntry], and [None] on the others. *)
let on_oauth_application_create_audit_entry
    (sel : ('a, Types.oauth_application_create_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OauthApplicationCreateAuditEntry"
    [ "OauthApplicationCreateAuditEntry" ]
    sel

(** [on_org_oauth_app_access_approved_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessApprovedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_approved_audit_entry
    (sel : ('a, Types.org_oauth_app_access_approved_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessApprovedAuditEntry"
    [ "OrgOauthAppAccessApprovedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_blocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessBlockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_blocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_blocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessBlockedAuditEntry"
    [ "OrgOauthAppAccessBlockedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_denied_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessDeniedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_denied_audit_entry
    (sel : ('a, Types.org_oauth_app_access_denied_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessDeniedAuditEntry"
    [ "OrgOauthAppAccessDeniedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_requested_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessRequestedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_requested_audit_entry
    (sel : ('a, Types.org_oauth_app_access_requested_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessRequestedAuditEntry"
    [ "OrgOauthAppAccessRequestedAuditEntry" ]
    sel

(** [on_org_oauth_app_access_unblocked_audit_entry sel] is [sel] on the objects of type [OrgOauthAppAccessUnblockedAuditEntry], and [None] on the others. *)
let on_org_oauth_app_access_unblocked_audit_entry
    (sel : ('a, Types.org_oauth_app_access_unblocked_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrgOauthAppAccessUnblockedAuditEntry"
    [ "OrgOauthAppAccessUnblockedAuditEntry" ]
    sel

(** [on_audit_entry sel] is [sel] on the objects that implement [AuditEntry], and [None] on the others. *)
let on_audit_entry (sel : ('a, Types.audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "AuditEntry"
    [
      "OauthApplicationCreateAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
    ]
    sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "OauthApplicationCreateAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
    ]
    sel

(** [on_organization_audit_entry_data sel] is [sel] on the objects that implement [OrganizationAuditEntryData], and [None] on the others. *)
let on_organization_audit_entry_data
    (sel : ('a, Types.organization_audit_entry_data) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationAuditEntryData"
    [
      "OauthApplicationCreateAuditEntry";
      "OrgOauthAppAccessApprovedAuditEntry";
      "OrgOauthAppAccessBlockedAuditEntry";
      "OrgOauthAppAccessDeniedAuditEntry";
      "OrgOauthAppAccessRequestedAuditEntry";
      "OrgOauthAppAccessUnblockedAuditEntry";
    ]
    sel
