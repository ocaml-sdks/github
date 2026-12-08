(** The enum [CopilotCodeReviewRequestReason].

The stable reason a Copilot code review request was denied or conflicted with an existing request.

{ul
 {- [`ACTOR_INELIGIBLE]: The actor is not eligible to request Copilot code reviews.}
 {- [`REPOSITORY_INELIGIBLE]: The repository is not eligible for Copilot code reviews.}
 {- [`APP_NOT_INSTALLED]: The Copilot code review reviewer app is not installed.}
 {- [`NO_QUOTA_REMAINING]: The actor has no Copilot code review quota remaining.}
 {- [`LICENSED_ORGANIZATION_UNAVAILABLE]: The organization providing the Copilot license is unavailable.}
 {- [`REQUEST_CONFLICT]: A Copilot code review request is already pending for this pull request.}} *)

type t = Types.copilot_code_review_request_reason

let to_string : t -> string = function
  | `ACTOR_INELIGIBLE -> "ACTOR_INELIGIBLE"
  | `REPOSITORY_INELIGIBLE -> "REPOSITORY_INELIGIBLE"
  | `APP_NOT_INSTALLED -> "APP_NOT_INSTALLED"
  | `NO_QUOTA_REMAINING -> "NO_QUOTA_REMAINING"
  | `LICENSED_ORGANIZATION_UNAVAILABLE -> "LICENSED_ORGANIZATION_UNAVAILABLE"
  | `REQUEST_CONFLICT -> "REQUEST_CONFLICT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACTOR_INELIGIBLE" -> `ACTOR_INELIGIBLE
  | "REPOSITORY_INELIGIBLE" -> `REPOSITORY_INELIGIBLE
  | "APP_NOT_INSTALLED" -> `APP_NOT_INSTALLED
  | "NO_QUOTA_REMAINING" -> `NO_QUOTA_REMAINING
  | "LICENSED_ORGANIZATION_UNAVAILABLE" -> `LICENSED_ORGANIZATION_UNAVAILABLE
  | "REQUEST_CONFLICT" -> `REQUEST_CONFLICT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CopilotCodeReviewRequestReason" ~dec:of_string
         ~enc:to_string Jsont.string))
