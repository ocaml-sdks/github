(** The object type [RepositoryTopic].

A repository-topic connects a repository to a topic. *)

open Graphql_select

type t = Types.repository_topic

(** The Node ID of the RepositoryTopic object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The HTTP path for this repository-topic. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The topic. *)
let topic (sel : ('a, Types.topic) Selection.t) : ('a, t) Selection.t =
  Field.obj "topic" "Topic" Field.(non_null named) sel

(** The HTTP URL for this repository-topic. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
