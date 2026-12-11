(** The object type [EnterpriseServerUserAccountsUpload].

A user accounts upload from an Enterprise Server installation. *)

open Graphql_select

type t = Types.enterprise_server_user_accounts_upload

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The enterprise to which this upload belongs. *)
let enterprise (sel : ('a, Types.enterprise) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "enterprise" "Enterprise" Field.(non_null named) sel

(** The Enterprise Server installation for which this upload was generated. *)
let enterprise_server_installation
    (sel : ('a, Types.enterprise_server_installation) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "enterpriseServerInstallation" "EnterpriseServerInstallation"
    Field.(non_null named)
    sel

(** The Node ID of the EnterpriseServerUserAccountsUpload object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the file uploaded. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The synchronization state of the upload *)
let sync_state :
    (Types.enterprise_server_user_accounts_upload_sync_state, t) Selection.t =
  Field.scalar "syncState" "EnterpriseServerUserAccountsUploadSyncState"
    Field.(non_null named)
    Enterprise_server_user_accounts_upload_sync_state.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseServerUserAccountsUpload] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseServerUserAccountsUpload" sel ids
