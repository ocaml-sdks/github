(** The object type [ExternalIdentitySamlAttributes].

SAML attributes for the External Identity *)

open Graphql_select

type t = Types.external_identity_saml_attributes

(** SAML Identity attributes *)
let attributes (sel : ('a, Types.external_identity_attribute) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "attributes" "ExternalIdentityAttribute"
    Field.(non_null (list (non_null named)))
    sel

(** The emails associated with the SAML identity *)
let emails (sel : ('a, Types.user_email_metadata) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "emails" "UserEmailMetadata" Field.(list (non_null named)) sel

(** Family name of the SAML identity *)
let family_name : (string option, t) Selection.t =
  Field.scalar "familyName" "String" Field.named Jsont.string

(** Given name of the SAML identity *)
let given_name : (string option, t) Selection.t =
  Field.scalar "givenName" "String" Field.named Jsont.string

(** The groups linked to this identity in IDP *)
let groups : (string list option, t) Selection.t =
  Field.scalar "groups" "String" Field.(list (non_null named)) Jsont.string

(** The NameID of the SAML identity *)
let name_id : (string option, t) Selection.t =
  Field.scalar "nameId" "String" Field.named Jsont.string

(** The userName of the SAML identity *)
let username : (string option, t) Selection.t =
  Field.scalar "username" "String" Field.named Jsont.string
