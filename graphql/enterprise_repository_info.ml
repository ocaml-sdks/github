(** The object type [EnterpriseRepositoryInfo].

A subset of repository information queryable from an enterprise. *)

open Graphql_select

type t = Types.enterprise_repository_info

(** The Node ID of the EnterpriseRepositoryInfo object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies if the repository is private or internal. *)
let is_private : (bool, t) Selection.t =
  Field.scalar "isPrivate" "Boolean" Field.(non_null named) Jsont.bool

(** The repository's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The repository's name with owner. *)
let name_with_owner : (string, t) Selection.t =
  Field.scalar "nameWithOwner" "String" Field.(non_null named) Jsont.string

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseRepositoryInfo] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseRepositoryInfo" sel ids
