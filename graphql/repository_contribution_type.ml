(** The enum [RepositoryContributionType].

The reason a repository is listed as 'contributed'.

{ul
 {- [`COMMIT]: Created a commit}
 {- [`ISSUE]: Created an issue}
 {- [`PULL_REQUEST]: Created a pull request}
 {- [`REPOSITORY]: Created the repository}
 {- [`PULL_REQUEST_REVIEW]: Reviewed a pull request}} *)

type t = Types.repository_contribution_type

let to_string : t -> string = function
  | `COMMIT -> "COMMIT"
  | `ISSUE -> "ISSUE"
  | `PULL_REQUEST -> "PULL_REQUEST"
  | `REPOSITORY -> "REPOSITORY"
  | `PULL_REQUEST_REVIEW -> "PULL_REQUEST_REVIEW"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COMMIT" -> `COMMIT
  | "ISSUE" -> `ISSUE
  | "PULL_REQUEST" -> `PULL_REQUEST
  | "REPOSITORY" -> `REPOSITORY
  | "PULL_REQUEST_REVIEW" -> `PULL_REQUEST_REVIEW
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryContributionType" ~dec:of_string
         ~enc:to_string Jsont.string))
