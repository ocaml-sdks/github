(** The object type [GitHubMetadata].

Represents information about the GitHub instance. *)

open Graphql_select

type t = Types.git_hub_metadata

(** Returns a String that's a SHA of [github-services] *)
let git_hub_services_sha : (Types.git_object_id, t) Selection.t =
  Field.scalar "gitHubServicesSha" "GitObjectID"
    Field.(non_null named)
    Git_object_id.jsont

(** IP addresses that users connect to for git operations *)
let git_ip_addresses : (string list option, t) Selection.t =
  Field.scalar "gitIpAddresses" "String"
    Field.(list (non_null named))
    Jsont.string

(** IP addresses that GitHub Enterprise Importer uses for outbound connections *)
let github_enterprise_importer_ip_addresses :
    (string list option, t) Selection.t =
  Field.scalar "githubEnterpriseImporterIpAddresses" "String"
    Field.(list (non_null named))
    Jsont.string

(** IP addresses that service hooks are sent from *)
let hook_ip_addresses : (string list option, t) Selection.t =
  Field.scalar "hookIpAddresses" "String"
    Field.(list (non_null named))
    Jsont.string

(** IP addresses that the importer connects from *)
let importer_ip_addresses : (string list option, t) Selection.t =
  Field.scalar "importerIpAddresses" "String"
    Field.(list (non_null named))
    Jsont.string

(** Whether or not users are verified *)
let is_password_authentication_verifiable : (bool, t) Selection.t =
  Field.scalar "isPasswordAuthenticationVerifiable" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** IP addresses for GitHub Pages' A records *)
let pages_ip_addresses : (string list option, t) Selection.t =
  Field.scalar "pagesIpAddresses" "String"
    Field.(list (non_null named))
    Jsont.string
