(** The object type [SecurityAdvisoryReference].

A GitHub Security Advisory Reference *)

open Graphql_select

type t = Types.security_advisory_reference

(** A publicly accessible reference *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
