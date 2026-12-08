(** The enum [RuleEnforcement].

The level of enforcement for a rule or ruleset.

{ul
 {- [`DISABLED]: Do not evaluate or enforce rules}
 {- [`ACTIVE]: Rules will be enforced}
 {- [`EVALUATE]: Allow admins to test rules before enforcing them. Admins can view insights on the Rule Insights page ([evaluate] is only available with GitHub Enterprise).}} *)

type t = Types.rule_enforcement

let to_string : t -> string = function
  | `DISABLED -> "DISABLED"
  | `ACTIVE -> "ACTIVE"
  | `EVALUATE -> "EVALUATE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "DISABLED" -> `DISABLED
  | "ACTIVE" -> `ACTIVE
  | "EVALUATE" -> `EVALUATE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RuleEnforcement" ~dec:of_string ~enc:to_string
         Jsont.string))
