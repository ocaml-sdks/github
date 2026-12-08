(** The object type [CodeCoverageParameters].

Enforce minimum line coverage thresholds on pull requests. This rule evaluates uploaded coverage data but does not wait for coverage uploads. To ensure coverage is evaluated before merging, make each status check associated with a coverage upload a required status check. *)

open Graphql_select

type t = Types.code_coverage_parameters

(** The maximum percentage points that line coverage may drop relative to the default branch. Pull requests that reduce line coverage by more than this amount will be blocked. *)
let max_coverage_drop : (float option, t) Selection.t =
  Field.scalar "maxCoverageDrop" "Float" Field.named Jsont.number

(** The absolute minimum line coverage percentage required. Pull requests with line coverage below this threshold will be blocked. *)
let minimum_coverage : (float option, t) Selection.t =
  Field.scalar "minimumCoverage" "Float" Field.named Jsont.number
