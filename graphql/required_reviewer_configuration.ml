(** The object type [RequiredReviewerConfiguration].

A reviewing team, and file patterns describing which files they must approve changes to. *)

open Graphql_select

type t = Types.required_reviewer_configuration

(** Array of file patterns. Pull requests which change matching files must be approved by the specified team. File patterns use fnmatch syntax. *)
let file_patterns : (string list, t) Selection.t =
  Field.scalar "filePatterns" "String"
    Field.(non_null (list (non_null named)))
    Jsont.string

(** Minimum number of approvals required from the specified team. If set to zero, the team will be added to the pull request but approval is optional. *)
let minimum_approvals : (int, t) Selection.t =
  Field.scalar "minimumApprovals" "Int" Field.(non_null named) Scalar.small_int

(** Node ID of the team which must review changes to matching files. *)
let reviewer_id : (Types.any Id.t, t) Selection.t =
  Field.scalar "reviewerId" "ID" Field.(non_null named) Id.jsont
