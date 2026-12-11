(** The object type [WorkflowRunFile].

An executed workflow file for a workflow run. *)

open Graphql_select

type t = Types.workflow_run_file

(** The Node ID of the WorkflowRunFile object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The path of the workflow file relative to its repository. *)
let path : (string, t) Selection.t =
  Field.scalar "path" "String" Field.(non_null named) Jsont.string

(** The direct link to the file in the repository which stores the workflow file. *)
let repository_file_url : (Types.uri, t) Selection.t =
  Field.scalar "repositoryFileUrl" "URI" Field.(non_null named) Uri.jsont

(** The repository name and owner which stores the workflow file. *)
let repository_name : (Types.uri, t) Selection.t =
  Field.scalar "repositoryName" "URI" Field.(non_null named) Uri.jsont

(** The HTTP path for this workflow run file *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The parent workflow run execution for this file. *)
let run (sel : ('a, Types.workflow_run) Selection.t) : ('a, t) Selection.t =
  Field.obj "run" "WorkflowRun" Field.(non_null named) sel

(** The HTTP URL for this workflow run file *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** If the viewer has permissions to push to the repository which stores the workflow. *)
let viewer_can_push_repository : (bool, t) Selection.t =
  Field.scalar "viewerCanPushRepository" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** If the viewer has permissions to read the repository which stores the workflow. *)
let viewer_can_read_repository : (bool, t) Selection.t =
  Field.scalar "viewerCanReadRepository" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [WorkflowRunFile] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"WorkflowRunFile" sel ids
