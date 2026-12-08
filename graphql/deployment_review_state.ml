(** The enum [DeploymentReviewState].

The possible states for a deployment review.

{ul
 {- [`APPROVED]: The deployment was approved.}
 {- [`REJECTED]: The deployment was rejected.}} *)

type t = Types.deployment_review_state

let to_string : t -> string = function
  | `APPROVED -> "APPROVED"
  | `REJECTED -> "REJECTED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "APPROVED" -> `APPROVED
  | "REJECTED" -> `REJECTED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DeploymentReviewState" ~dec:of_string ~enc:to_string
         Jsont.string))
