(** The object type [PackageVersionStatistics].

Represents a object that contains package version activity statistics such as downloads. *)

open Graphql_select

type t = Types.package_version_statistics

(** Number of times the package was downloaded since it was created. *)
let downloads_total_count : (int, t) Selection.t =
  Field.scalar "downloadsTotalCount" "Int"
    Field.(non_null named)
    Scalar.small_int
