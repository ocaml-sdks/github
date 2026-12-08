(** The object type [DependencyGraphDependency].

A dependency manifest entry *)

open Graphql_select

type t = Types.dependency_graph_dependency

(** Does the dependency itself have dependencies? *)
let has_dependencies : (bool, t) Selection.t =
  Field.scalar "hasDependencies" "Boolean" Field.(non_null named) Jsont.bool

include (
  struct
    let package_label : (string, t) Selection.t =
      Field.scalar "packageLabel" "String" Field.(non_null named) Jsont.string
  end :
    sig
      val package_label : (string, t) Selection.t
      [@@ocaml.deprecated
        "`packageLabel` will be removed. Use normalized `packageName` field \
         instead. Removal on 2022-10-01 UTC."]
      (** The original name of the package, as it appears in the manifest. *)
    end)

(** The dependency package manager *)
let package_manager : (string option, t) Selection.t =
  Field.scalar "packageManager" "String" Field.named Jsont.string

(** The name of the package in the canonical form used by the package manager. *)
let package_name : (string, t) Selection.t =
  Field.scalar "packageName" "String" Field.(non_null named) Jsont.string

(** Public preview: The dependency package URL *)
let package_url : (Types.uri option, t) Selection.t =
  Field.scalar "packageUrl" "URI" Field.named Uri.jsont

(** Public preview: The relationship of the dependency. Can be direct, transitive, or unknown *)
let relationship : (string, t) Selection.t =
  Field.scalar "relationship" "String" Field.(non_null named) Jsont.string

(** The repository containing the package *)
let repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named sel

(** The dependency version requirements *)
let requirements : (string, t) Selection.t =
  Field.scalar "requirements" "String" Field.(non_null named) Jsont.string
