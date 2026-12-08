(** The object type [SponsorEdge].

Represents a user or organization who is sponsoring someone in GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsor_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of the edge. *)
let node (sel : ('a, Types.sponsor) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "Sponsor" Field.named sel
