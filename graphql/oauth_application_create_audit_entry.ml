(** The object type [OauthApplicationCreateAuditEntry].

Audit log entry for a oauth_application.create event. *)

open Graphql_select

type t = Types.oauth_application_create_audit_entry

include (
  struct
    let action : (string, t) Selection.t =
      Field.scalar "action" "String" Field.(non_null named) Jsont.string
  end :
    sig
      val action : (string, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The action name *)
    end)

include (
  struct
    let actor (sel : ('a, Types.audit_entry_actor) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "actor" "AuditEntryActor" Field.named sel
  end :
    sig
      val actor :
        ('a, Types.audit_entry_actor) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The user who initiated the action *)
    end)

include (
  struct
    let actor_ip : (string option, t) Selection.t =
      Field.scalar "actorIp" "String" Field.named Jsont.string
  end :
    sig
      val actor_ip : (string option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The IP address of the actor *)
    end)

include (
  struct
    let actor_location (sel : ('a, Types.actor_location) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "actorLocation" "ActorLocation" Field.named sel
  end :
    sig
      val actor_location :
        ('a, Types.actor_location) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** A readable representation of the actor's location *)
    end)

include (
  struct
    let actor_login : (string option, t) Selection.t =
      Field.scalar "actorLogin" "String" Field.named Jsont.string
  end :
    sig
      val actor_login : (string option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The username of the user who initiated the action *)
    end)

include (
  struct
    let actor_resource_path : (Types.uri option, t) Selection.t =
      Field.scalar "actorResourcePath" "URI" Field.named Uri.jsont
  end :
    sig
      val actor_resource_path : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP path for the actor. *)
    end)

include (
  struct
    let actor_url : (Types.uri option, t) Selection.t =
      Field.scalar "actorUrl" "URI" Field.named Uri.jsont
  end :
    sig
      val actor_url : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP URL for the actor. *)
    end)

include (
  struct
    let application_url : (Types.uri option, t) Selection.t =
      Field.scalar "applicationUrl" "URI" Field.named Uri.jsont
  end :
    sig
      val application_url : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The application URL of the OAuth application. *)
    end)

include (
  struct
    let callback_url : (Types.uri option, t) Selection.t =
      Field.scalar "callbackUrl" "URI" Field.named Uri.jsont
  end :
    sig
      val callback_url : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The callback URL of the OAuth application. *)
    end)

include (
  struct
    let created_at : (Ptime.t, t) Selection.t =
      Field.scalar "createdAt" "PreciseDateTime"
        Field.(non_null named)
        Scalar.date_time
  end :
    sig
      val created_at : (Ptime.t, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The time the action was initiated *)
    end)

(** The Node ID of the OauthApplicationCreateAuditEntry object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the OAuth application. *)
let oauth_application_name : (string option, t) Selection.t =
  Field.scalar "oauthApplicationName" "String" Field.named Jsont.string

(** The HTTP path for the OAuth application *)
let oauth_application_resource_path : (Types.uri option, t) Selection.t =
  Field.scalar "oauthApplicationResourcePath" "URI" Field.named Uri.jsont

(** The HTTP URL for the OAuth application *)
let oauth_application_url : (Types.uri option, t) Selection.t =
  Field.scalar "oauthApplicationUrl" "URI" Field.named Uri.jsont

include (
  struct
    let operation_type : (Types.operation_type option, t) Selection.t =
      Field.scalar "operationType" "OperationType" Field.named
        Operation_type.jsont
  end :
    sig
      val operation_type : (Types.operation_type option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The corresponding operation type for the action *)
    end)

include (
  struct
    let organization (sel : ('a, Types.organization) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "organization" "Organization" Field.named sel
  end :
    sig
      val organization :
        ('a, Types.organization) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The Organization associated with the Audit Entry. *)
    end)

include (
  struct
    let organization_name : (string option, t) Selection.t =
      Field.scalar "organizationName" "String" Field.named Jsont.string
  end :
    sig
      val organization_name : (string option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The name of the Organization. *)
    end)

include (
  struct
    let organization_resource_path : (Types.uri option, t) Selection.t =
      Field.scalar "organizationResourcePath" "URI" Field.named Uri.jsont
  end :
    sig
      val organization_resource_path : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP path for the organization *)
    end)

include (
  struct
    let organization_url : (Types.uri option, t) Selection.t =
      Field.scalar "organizationUrl" "URI" Field.named Uri.jsont
  end :
    sig
      val organization_url : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP URL for the organization *)
    end)

include (
  struct
    let rate_limit : (int option, t) Selection.t =
      Field.scalar "rateLimit" "Int" Field.named Scalar.small_int
  end :
    sig
      val rate_limit : (int option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The rate limit of the OAuth application. *)
    end)

include (
  struct
    let state :
        (Types.oauth_application_create_audit_entry_state option, t) Selection.t
        =
      Field.scalar "state" "OauthApplicationCreateAuditEntryState" Field.named
        Oauth_application_create_audit_entry_state.jsont
  end :
    sig
      val state :
        (Types.oauth_application_create_audit_entry_state option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The state of the OAuth application. *)
    end)

include (
  struct
    let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
      Field.obj "user" "User" Field.named sel
  end :
    sig
      val user : ('a, Types.user) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The user affected by the action *)
    end)

include (
  struct
    let user_login : (string option, t) Selection.t =
      Field.scalar "userLogin" "String" Field.named Jsont.string
  end :
    sig
      val user_login : (string option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** For actions involving two users, the actor is the initiator and the user is the affected user. *)
    end)

include (
  struct
    let user_resource_path : (Types.uri option, t) Selection.t =
      Field.scalar "userResourcePath" "URI" Field.named Uri.jsont
  end :
    sig
      val user_resource_path : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP path for the user. *)
    end)

include (
  struct
    let user_url : (Types.uri option, t) Selection.t =
      Field.scalar "userUrl" "URI" Field.named Uri.jsont
  end :
    sig
      val user_url : (Types.uri option, t) Selection.t
      [@@ocaml.deprecated
        "The GraphQL audit-log is deprecated. Please use the REST API instead. \
         Removal on 2026-04-01 UTC."]
      (** The HTTP URL for the user. *)
    end)

(** [lookup sel ids] is [sel] on the objects of type [OauthApplicationCreateAuditEntry] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"OauthApplicationCreateAuditEntry" sel ids
