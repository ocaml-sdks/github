(** The enum [PinnableItemType].

Represents items that can be pinned to a profile page or dashboard.

{ul
 {- [`REPOSITORY]: A repository.}
 {- [`GIST]: A gist.}
 {- [`ISSUE]: An issue.}
 {- [`PROJECT]: A project.}
 {- [`PULL_REQUEST]: A pull request.}
 {- [`USER]: A user.}
 {- [`ORGANIZATION]: An organization.}
 {- [`TEAM]: A team.}} *)

type t = Types.pinnable_item_type

let to_string : t -> string = function
  | `REPOSITORY -> "REPOSITORY"
  | `GIST -> "GIST"
  | `ISSUE -> "ISSUE"
  | `PROJECT -> "PROJECT"
  | `PULL_REQUEST -> "PULL_REQUEST"
  | `USER -> "USER"
  | `ORGANIZATION -> "ORGANIZATION"
  | `TEAM -> "TEAM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "REPOSITORY" -> `REPOSITORY
  | "GIST" -> `GIST
  | "ISSUE" -> `ISSUE
  | "PROJECT" -> `PROJECT
  | "PULL_REQUEST" -> `PULL_REQUEST
  | "USER" -> `USER
  | "ORGANIZATION" -> `ORGANIZATION
  | "TEAM" -> `TEAM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PinnableItemType" ~dec:of_string ~enc:to_string
         Jsont.string))
