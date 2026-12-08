(** The enum [RepoChangeMergeSettingAuditEntryMergeType].

The merge options available for pull requests to this repository.

{ul
 {- [`MERGE]: The pull request is added to the base branch in a merge commit.}
 {- [`REBASE]: Commits from the pull request are added onto the base branch individually without a merge commit.}
 {- [`SQUASH]: The pull request's commits are squashed into a single commit before they are merged to the base branch.}} *)

type t = Types.repo_change_merge_setting_audit_entry_merge_type

let to_string : t -> string = function
  | `MERGE -> "MERGE"
  | `REBASE -> "REBASE"
  | `SQUASH -> "SQUASH"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MERGE" -> `MERGE
  | "REBASE" -> `REBASE
  | "SQUASH" -> `SQUASH
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepoChangeMergeSettingAuditEntryMergeType"
         ~dec:of_string ~enc:to_string Jsont.string))
