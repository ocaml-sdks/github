(** The enum [DeploymentProtectionRuleType].

The possible protection rule types.

{ul
 {- [`REQUIRED_REVIEWERS]: Required reviewers}
 {- [`WAIT_TIMER]: Wait timer}
 {- [`BRANCH_POLICY]: Branch policy}} *)

type t = Types.deployment_protection_rule_type

let to_string : t -> string = function
  | `REQUIRED_REVIEWERS -> "REQUIRED_REVIEWERS"
  | `WAIT_TIMER -> "WAIT_TIMER"
  | `BRANCH_POLICY -> "BRANCH_POLICY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REQUIRED_REVIEWERS" -> `REQUIRED_REVIEWERS
  | "WAIT_TIMER" -> `WAIT_TIMER
  | "BRANCH_POLICY" -> `BRANCH_POLICY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeploymentProtectionRuleType" ~dec:of_string
         ~enc:to_string Jsont.string))
