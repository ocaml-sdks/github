(** The object type [VerifiableDomain].

A domain that can be verified or approved for an organization or an enterprise. *)

open Graphql_select

type t = Types.verifiable_domain

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The DNS host name that should be used for verification. *)
let dns_host_name : (Types.uri option, t) Selection.t =
  Field.scalar "dnsHostName" "URI" Field.named Uri.jsont

(** The unicode encoded domain. *)
let domain : (Types.uri, t) Selection.t =
  Field.scalar "domain" "URI" Field.(non_null named) Uri.jsont

(** Whether a TXT record for verification with the expected host name was found. *)
let has_found_host_name : (bool, t) Selection.t =
  Field.scalar "hasFoundHostName" "Boolean" Field.(non_null named) Jsont.bool

(** Whether a TXT record for verification with the expected verification token was found. *)
let has_found_verification_token : (bool, t) Selection.t =
  Field.scalar "hasFoundVerificationToken" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The Node ID of the VerifiableDomain object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not the domain is approved. *)
let is_approved : (bool, t) Selection.t =
  Field.scalar "isApproved" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this domain is required to exist for an organization or enterprise policy to be enforced. *)
let is_required_for_policy_enforcement : (bool, t) Selection.t =
  Field.scalar "isRequiredForPolicyEnforcement" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether or not the domain is verified. *)
let is_verified : (bool, t) Selection.t =
  Field.scalar "isVerified" "Boolean" Field.(non_null named) Jsont.bool

(** The owner of the domain. *)
let owner (sel : ('a, Types.verifiable_domain_owner) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "owner" "VerifiableDomainOwner" Field.(non_null named) sel

(** The punycode encoded domain. *)
let punycode_encoded_domain : (Types.uri, t) Selection.t =
  Field.scalar "punycodeEncodedDomain" "URI" Field.(non_null named) Uri.jsont

(** The time that the current verification token will expire. *)
let token_expiration_time : (Ptime.t option, t) Selection.t =
  Field.scalar "tokenExpirationTime" "DateTime" Field.named Scalar.date_time

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The current verification token for the domain. *)
let verification_token : (string option, t) Selection.t =
  Field.scalar "verificationToken" "String" Field.named Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [VerifiableDomain] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"VerifiableDomain" sel ids
