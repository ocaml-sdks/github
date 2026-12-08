(** The enum [ProjectV2FieldType].

The type of a project field.

{ul
 {- [`ASSIGNEES]: Assignees}
 {- [`LINKED_PULL_REQUESTS]: Linked Pull Requests}
 {- [`REVIEWERS]: Reviewers}
 {- [`LABELS]: Labels}
 {- [`MILESTONE]: Milestone}
 {- [`REPOSITORY]: Repository}
 {- [`TITLE]: Title}
 {- [`TEXT]: Text}
 {- [`SINGLE_SELECT]: Single Select}
 {- [`MULTI_SELECT]: Multi Select}
 {- [`NUMBER]: Number}
 {- [`DATE]: Date}
 {- [`ITERATION]: Iteration}
 {- [`TRACKS]: Tracks}
 {- [`TRACKED_BY]: Tracked by}
 {- [`ISSUE_TYPE]: Issue type}
 {- [`PARENT_ISSUE]: Parent issue}
 {- [`SUB_ISSUES_PROGRESS]: Sub-issues progress}
 {- [`CREATED]: Created}
 {- [`UPDATED]: Updated}
 {- [`CLOSED]: Closed}} *)

type t = Types.project_v2_field_type

let to_string : t -> string = function
  | `ASSIGNEES -> "ASSIGNEES"
  | `LINKED_PULL_REQUESTS -> "LINKED_PULL_REQUESTS"
  | `REVIEWERS -> "REVIEWERS"
  | `LABELS -> "LABELS"
  | `MILESTONE -> "MILESTONE"
  | `REPOSITORY -> "REPOSITORY"
  | `TITLE -> "TITLE"
  | `TEXT -> "TEXT"
  | `SINGLE_SELECT -> "SINGLE_SELECT"
  | `MULTI_SELECT -> "MULTI_SELECT"
  | `NUMBER -> "NUMBER"
  | `DATE -> "DATE"
  | `ITERATION -> "ITERATION"
  | `TRACKS -> "TRACKS"
  | `TRACKED_BY -> "TRACKED_BY"
  | `ISSUE_TYPE -> "ISSUE_TYPE"
  | `PARENT_ISSUE -> "PARENT_ISSUE"
  | `SUB_ISSUES_PROGRESS -> "SUB_ISSUES_PROGRESS"
  | `CREATED -> "CREATED"
  | `UPDATED -> "UPDATED"
  | `CLOSED -> "CLOSED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ASSIGNEES" -> `ASSIGNEES
  | "LINKED_PULL_REQUESTS" -> `LINKED_PULL_REQUESTS
  | "REVIEWERS" -> `REVIEWERS
  | "LABELS" -> `LABELS
  | "MILESTONE" -> `MILESTONE
  | "REPOSITORY" -> `REPOSITORY
  | "TITLE" -> `TITLE
  | "TEXT" -> `TEXT
  | "SINGLE_SELECT" -> `SINGLE_SELECT
  | "MULTI_SELECT" -> `MULTI_SELECT
  | "NUMBER" -> `NUMBER
  | "DATE" -> `DATE
  | "ITERATION" -> `ITERATION
  | "TRACKS" -> `TRACKS
  | "TRACKED_BY" -> `TRACKED_BY
  | "ISSUE_TYPE" -> `ISSUE_TYPE
  | "PARENT_ISSUE" -> `PARENT_ISSUE
  | "SUB_ISSUES_PROGRESS" -> `SUB_ISSUES_PROGRESS
  | "CREATED" -> `CREATED
  | "UPDATED" -> `UPDATED
  | "CLOSED" -> `CLOSED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2FieldType" ~dec:of_string ~enc:to_string
         Jsont.string))
