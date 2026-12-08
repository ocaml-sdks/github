(** The interface [TopicAuditEntryData].

Metadata for an audit entry with a topic. *)

open Graphql_select

type t = Types.topic_audit_entry_data

(** The name of the topic added to the repository *)
let topic (sel : ('a, Types.topic) Selection.t) : ('a option, t) Selection.t =
  Field.obj "topic" "Topic" Field.named sel

(** The name of the topic added to the repository *)
let topic_name : (string option, t) Selection.t =
  Field.scalar "topicName" "String" Field.named Jsont.string

(** [on_repo_add_topic_audit_entry sel] is [sel] on the objects of type [RepoAddTopicAuditEntry], and [None] on the others. *)
let on_repo_add_topic_audit_entry
    (sel : ('a, Types.repo_add_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoAddTopicAuditEntry" [ "RepoAddTopicAuditEntry" ] sel

(** [on_repo_remove_topic_audit_entry sel] is [sel] on the objects of type [RepoRemoveTopicAuditEntry], and [None] on the others. *)
let on_repo_remove_topic_audit_entry
    (sel : ('a, Types.repo_remove_topic_audit_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepoRemoveTopicAuditEntry" [ "RepoRemoveTopicAuditEntry" ] sel
