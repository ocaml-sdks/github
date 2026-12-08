(** The object type [SecurityAdvisoryPackage].

An individual package *)

open Graphql_select

type t = Types.security_advisory_package

(** The ecosystem the package belongs to, e.g. RUBYGEMS, NPM *)
let ecosystem : (Types.security_advisory_ecosystem, t) Selection.t =
  Field.scalar "ecosystem" "SecurityAdvisoryEcosystem"
    Field.(non_null named)
    Security_advisory_ecosystem.jsont

(** The package name *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string
