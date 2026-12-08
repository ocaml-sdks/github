(** The object type [ExternalIdentityScimAttributes].

SCIM attributes for the External Identity *)

open Graphql_select

type t = Types.external_identity_scim_attributes

(** The emails associated with the SCIM identity *)
let emails (sel : ('a, Types.user_email_metadata) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "emails" "UserEmailMetadata" Field.(list (non_null named)) sel

(** Family name of the SCIM identity *)
let family_name : (string option, t) Selection.t =
  Field.scalar "familyName" "String" Field.named Jsont.string

(** Given name of the SCIM identity *)
let given_name : (string option, t) Selection.t =
  Field.scalar "givenName" "String" Field.named Jsont.string

(** The groups linked to this identity in IDP *)
let groups : (string list option, t) Selection.t =
  Field.scalar "groups" "String" Field.(list (non_null named)) Jsont.string

(** The userName of the SCIM identity *)
let username : (string option, t) Selection.t =
  Field.scalar "username" "String" Field.named Jsont.string
