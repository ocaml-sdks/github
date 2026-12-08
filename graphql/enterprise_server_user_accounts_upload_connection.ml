(** The object type [EnterpriseServerUserAccountsUploadConnection].

The connection type for EnterpriseServerUserAccountsUpload. *)

open Graphql_select

type t = Types.enterprise_server_user_accounts_upload_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges
    (sel : ('a, Types.enterprise_server_user_accounts_upload_edge) Selection.t)
    : ('a option list option, t) Selection.t =
  Field.obj "edges" "EnterpriseServerUserAccountsUploadEdge"
    Field.(list named)
    sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int
