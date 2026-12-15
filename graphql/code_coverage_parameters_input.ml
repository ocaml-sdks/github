(** The input object [CodeCoverageParametersInput].

Enforce minimum line coverage thresholds on pull requests. This rule evaluates uploaded coverage data but does not wait for coverage uploads. To ensure coverage is evaluated before merging, make each status check associated with a coverage upload a required status check. *)

open Graphql_select

type t = Types.code_coverage_parameters_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_max_coverage_drop]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [max_coverage_drop]: The maximum percentage points that line coverage may drop relative to the default branch. Pull requests that reduce line coverage by more than this amount will be blocked.}
 {- [minimum_coverage]: The absolute minimum line coverage percentage required. Pull requests with line coverage below this threshold will be blocked.}} *)
let make ?max_coverage_drop ?minimum_coverage () : t =
  Input.make
    [
      Input.opt "maxCoverageDrop" Jsont.number max_coverage_drop;
      Input.opt "minimumCoverage" Jsont.number minimum_coverage;
    ]

(** [clear_max_coverage_drop t] is [t] with the field [maxCoverageDrop] set to [null], whatever [make] gave it. This is not the same as leaving [~max_coverage_drop] out of [make]: see {!make}. *)
let clear_max_coverage_drop (t : t) : t = Input.clear "maxCoverageDrop" t

(** [clear_minimum_coverage t] is [t] with the field [minimumCoverage] set to [null], whatever [make] gave it. This is not the same as leaving [~minimum_coverage] out of [make]: see {!make}. *)
let clear_minimum_coverage (t : t) : t = Input.clear "minimumCoverage" t
