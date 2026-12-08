(** The object type [SecurityAdvisoryPackageVersion].

An individual package version *)

open Graphql_select

type t = Types.security_advisory_package_version

(** The package name or version *)
let identifier : (string, t) Selection.t =
  Field.scalar "identifier" "String" Field.(non_null named) Jsont.string
