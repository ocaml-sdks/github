(** The object type [ExternalIdentity].

An external identity provisioned by SAML SSO or SCIM. If SAML is configured on the organization, the external identity is visible to (1) organization owners, (2) organization owners' personal access tokens (classic) with read:org or admin:org scope, (3) GitHub App with an installation token with read or write access to members. If SAML is configured on the enterprise, the external identity is visible to (1) enterprise owners, (2) enterprise owners' personal access tokens (classic) with read:enterprise or admin:enterprise scope. *)

open Graphql_select

type t = Types.external_identity

(** The GUID for this identity *)
let guid : (string, t) Selection.t =
  Field.scalar "guid" "String" Field.(non_null named) Jsont.string

(** The Node ID of the ExternalIdentity object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Organization invitation for this SCIM-provisioned external identity *)
let organization_invitation
    (sel : ('a, Types.organization_invitation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "organizationInvitation" "OrganizationInvitation" Field.named sel

(** SAML Identity attributes *)
let saml_identity
    (sel : ('a, Types.external_identity_saml_attributes) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "samlIdentity" "ExternalIdentitySamlAttributes" Field.named sel

(** SCIM Identity attributes *)
let scim_identity
    (sel : ('a, Types.external_identity_scim_attributes) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "scimIdentity" "ExternalIdentityScimAttributes" Field.named sel

(** User linked to this external identity. Will be NULL if this identity has not been claimed by an organization member. *)
let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "user" "User" Field.named sel

(** [lookup sel ids] is [sel] on the objects of type [ExternalIdentity] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"ExternalIdentity" sel ids
