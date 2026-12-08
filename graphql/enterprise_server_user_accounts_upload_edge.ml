(** The object type [EnterpriseServerUserAccountsUploadEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.enterprise_server_user_accounts_upload_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.enterprise_server_user_accounts_upload) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "node" "EnterpriseServerUserAccountsUpload" Field.named sel
