(** The enum [MigrationSourceType].

Represents the different GitHub Enterprise Importer (GEI) migration sources.

{ul
 {- [`AZURE_DEVOPS]: An Azure DevOps migration source.}
 {- [`BITBUCKET_SERVER]: A Bitbucket Server migration source.}
 {- [`GITHUB_ARCHIVE]: A GitHub Migration API source.}
 {- [`GITLAB]: A GitLab migration source.}} *)

type t = Types.migration_source_type

let to_string : t -> string = function
  | `AZURE_DEVOPS -> "AZURE_DEVOPS"
  | `BITBUCKET_SERVER -> "BITBUCKET_SERVER"
  | `GITHUB_ARCHIVE -> "GITHUB_ARCHIVE"
  | `GITLAB -> "GITLAB"
  | `Unknown s -> s

let of_string : string -> t = function
  | "AZURE_DEVOPS" -> `AZURE_DEVOPS
  | "BITBUCKET_SERVER" -> `BITBUCKET_SERVER
  | "GITHUB_ARCHIVE" -> `GITHUB_ARCHIVE
  | "GITLAB" -> `GITLAB
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"MigrationSourceType" ~dec:of_string ~enc:to_string
         Jsont.string))
