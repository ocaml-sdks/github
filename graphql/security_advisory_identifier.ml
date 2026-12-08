(** The object type [SecurityAdvisoryIdentifier].

A GitHub Security Advisory Identifier *)

open Graphql_select

type t = Types.security_advisory_identifier

(** The identifier type, e.g. GHSA, CVE *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string

(** The identifier *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
