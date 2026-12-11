(** The object type [OIDCProvider].

An OIDC identity provider configured to provision identities for an enterprise. Visible to enterprise owners or enterprise owners' personal access tokens (classic) with read:enterprise or admin:enterprise scope. *)

open Graphql_select

type t = Types.oidc_provider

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

(** The Node ID of the OIDCProvider object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The OIDC identity provider type *)
let provider_type : (Types.oidc_provider_type, t) Selection.t =
  Field.scalar "providerType" "OIDCProviderType"
    Field.(non_null named)
    Oidc_provider_type.jsont

(** The id of the tenant this provider is attached to *)
let tenant_id : (string, t) Selection.t =
  Field.scalar "tenantId" "String" Field.(non_null named) Jsont.string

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
  Page.field ~typename:"OIDCProvider"
    (fun after ->
      external_identities ?members_only ?login ?user_name ?after ?first
        (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [OIDCProvider] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"OIDCProvider" sel ids
