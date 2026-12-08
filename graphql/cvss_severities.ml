(** The object type [CvssSeverities].

The Common Vulnerability Scoring System *)

open Graphql_select

type t = Types.cvss_severities

(** The CVSS v3 severity associated with this advisory *)
let cvss_v3 (sel : ('a, Types.cvss) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cvssV3" "CVSS" Field.named sel

(** The CVSS v4 severity associated with this advisory *)
let cvss_v4 (sel : ('a, Types.cvss) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cvssV4" "CVSS" Field.named sel
