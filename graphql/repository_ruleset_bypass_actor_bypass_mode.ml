(** The enum [RepositoryRulesetBypassActorBypassMode].

The bypass mode for a specific actor on a ruleset.

{ul
 {- [`ALWAYS]: The actor can always bypass rules}
 {- [`PULL_REQUEST]: The actor can only bypass rules via a pull request}
 {- [`EXEMPT]: The actor is exempt from rules without generating a pass / fail result}} *)

type t = Types.repository_ruleset_bypass_actor_bypass_mode

let to_string : t -> string = function
  | `ALWAYS -> "ALWAYS"
  | `PULL_REQUEST -> "PULL_REQUEST"
  | `EXEMPT -> "EXEMPT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ALWAYS" -> `ALWAYS
  | "PULL_REQUEST" -> `PULL_REQUEST
  | "EXEMPT" -> `EXEMPT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryRulesetBypassActorBypassMode" ~dec:of_string
         ~enc:to_string Jsont.string))
