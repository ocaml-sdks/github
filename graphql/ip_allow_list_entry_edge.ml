(** The object type [IpAllowListEntryEdge].

An edge in a connection. *)

open Graphql_select

type t = Types.ip_allow_list_entry_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.ip_allow_list_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "node" "IpAllowListEntry" Field.named sel
