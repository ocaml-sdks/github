(** The object type [EnterpriseFailedInvitationConnection].

The connection type for OrganizationInvitation. *)

open Graphql_select

type t = Types.enterprise_failed_invitation_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.enterprise_failed_invitation_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "EnterpriseFailedInvitationEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the total count of unique users in the connection. *)
let total_unique_user_count : (int, t) Selection.t =
  Field.scalar "totalUniqueUserCount" "Int"
    Field.(non_null named)
    Scalar.small_int
