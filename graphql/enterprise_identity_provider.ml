(** The object type [EnterpriseIdentityProvider].

An identity provider configured to provision identities for an enterprise. Visible to enterprise owners or enterprise owners' personal access tokens (classic) with read:enterprise or admin:enterprise scope. *)

open Graphql_select

type t = Types.enterprise_identity_provider

(** The digest algorithm used to sign SAML requests for the identity provider. *)
let digest_method : (Types.saml_digest_algorithm option, t) Selection.t =
  Field.scalar "digestMethod" "SamlDigestAlgorithm" Field.named
    Saml_digest_algorithm.jsont

(** The enterprise this identity provider belongs to. *)
let enterprise (sel : ('a, Types.enterprise) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "enterprise" "Enterprise" Field.named sel

(** ExternalIdentities provisioned by this identity provider.

{ul
 {- [members_only]: Filter to external identities with valid org membership only}
 {- [login]: Filter to external identities with the users login}
 {- [user_name]: Filter to external identities with the users userName/NameID attribute}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let external_identities ?members_only ?login ?user_name ?after ?before ?first
    ?last (sel : ('a, Types.external_identity_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "externalIdentities" "ExternalIdentityConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "membersOnly" "Boolean" Jsont.bool members_only;
        Field.opt "login" "String" Jsont.string login;
        Field.opt "userName" "String" Jsont.string user_name;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The Node ID of the EnterpriseIdentityProvider object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The x509 certificate used by the identity provider to sign assertions and responses. *)
let idp_certificate : (Types.x509_certificate option, t) Selection.t =
  Field.scalar "idpCertificate" "X509Certificate" Field.named
    X509_certificate.jsont

(** The Issuer Entity ID for the SAML identity provider. *)
let issuer : (string option, t) Selection.t =
  Field.scalar "issuer" "String" Field.named Jsont.string

(** Recovery codes that can be used by admins to access the enterprise if the identity provider is unavailable. *)
let recovery_codes : (string list option, t) Selection.t =
  Field.scalar "recoveryCodes" "String"
    Field.(list (non_null named))
    Jsont.string

(** The signature algorithm used to sign SAML requests for the identity provider. *)
let signature_method : (Types.saml_signature_algorithm option, t) Selection.t =
  Field.scalar "signatureMethod" "SamlSignatureAlgorithm" Field.named
    Saml_signature_algorithm.jsont

(** The URL endpoint for the identity provider's SAML SSO. *)
let sso_url : (Types.uri option, t) Selection.t =
  Field.scalar "ssoUrl" "URI" Field.named Uri.jsont

(** [external_identities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [members_only]: Filter to external identities with valid org membership only}
 {- [login]: Filter to external identities with the users login}
 {- [user_name]: Filter to external identities with the users userName/NameID attribute}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let external_identities_paged ?members_only ?login ?user_name ?after ?first
    (sel : ('a, Types.external_identity) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseIdentityProvider"
    (fun after ->
      external_identities ?members_only ?login ?user_name ?after ?first
        (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseIdentityProvider] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseIdentityProvider" sel ids
