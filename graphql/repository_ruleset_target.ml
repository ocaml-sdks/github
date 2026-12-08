(** The enum [RepositoryRulesetTarget].

The targets supported for rulesets.

{ul
 {- [`BRANCH]: Branch}
 {- [`TAG]: Tag}
 {- [`PUSH]: Push}
 {- [`REPOSITORY]: repository}} *)

type t = Types.repository_ruleset_target

let to_string : t -> string = function
  | `BRANCH -> "BRANCH"
  | `TAG -> "TAG"
  | `PUSH -> "PUSH"
  | `REPOSITORY -> "REPOSITORY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "BRANCH" -> `BRANCH
  | "TAG" -> `TAG
  | "PUSH" -> `PUSH
  | "REPOSITORY" -> `REPOSITORY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryRulesetTarget" ~dec:of_string ~enc:to_string
         Jsont.string))
