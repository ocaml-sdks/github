(** The object type [PackageStatistics].

Represents a object that contains package activity statistics such as downloads. *)

open Graphql_select

type t = Types.package_statistics

(** Number of times the package was downloaded since it was created. *)
let downloads_total_count : (int, t) Selection.t =
  Field.scalar "downloadsTotalCount" "Int"
    Field.(non_null named)
    Scalar.small_int
