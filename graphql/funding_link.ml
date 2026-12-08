(** The object type [FundingLink].

A funding platform link for a repository. *)

open Graphql_select

type t = Types.funding_link

(** The funding platform this link is for. *)
let platform : (Types.funding_platform, t) Selection.t =
  Field.scalar "platform" "FundingPlatform"
    Field.(non_null named)
    Funding_platform.jsont

(** The configured URL for this funding link. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
