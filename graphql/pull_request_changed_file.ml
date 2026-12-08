(** The object type [PullRequestChangedFile].

A file changed in a pull request. *)

open Graphql_select

type t = Types.pull_request_changed_file

(** The number of additions to the file. *)
let additions : (int64, t) Selection.t =
  Field.scalar "additions" "Int" Field.(non_null named) Scalar.int

(** How the file was changed in this PullRequest *)
let change_type : (Types.patch_status, t) Selection.t =
  Field.scalar "changeType" "PatchStatus"
    Field.(non_null named)
    Patch_status.jsont

(** The number of deletions to the file. *)
let deletions : (int64, t) Selection.t =
  Field.scalar "deletions" "Int" Field.(non_null named) Scalar.int

(** The path of the file. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The state of the file for the viewer. *)
let viewer_viewed_state : (Types.file_viewed_state, t) Selection.t =
  Field.scalar "viewerViewedState" "FileViewedState"
    Field.(non_null named)
    File_viewed_state.jsont
