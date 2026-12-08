(** The enum [EnterpriseUserDeployment].

The possible GitHub Enterprise deployments where this user can exist.

{ul
 {- [`CLOUD]: The user is part of a GitHub Enterprise Cloud deployment.}
 {- [`SERVER]: The user is part of a GitHub Enterprise Server deployment.}} *)

type t = Types.enterprise_user_deployment

let to_string : t -> string = function
  | `CLOUD -> "CLOUD"
  | `SERVER -> "SERVER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CLOUD" -> `CLOUD
  | "SERVER" -> `SERVER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseUserDeployment" ~dec:of_string ~enc:to_string
         Jsont.string))
