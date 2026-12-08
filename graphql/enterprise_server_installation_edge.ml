(** The object type [EnterpriseServerInstallationEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.enterprise_server_installation_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.enterprise_server_installation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "EnterpriseServerInstallation" Field.named sel
