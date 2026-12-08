(** The interface [RepositoryOwner].

Represents an owner of a Repository. *)

open Graphql_select

type t = Types.repository_owner

(** A URL pointing to the owner's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The Node ID of the RepositoryOwner object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The username used to login. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** A list of repositories that the user owns.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Array of viewer's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the current viewer owns.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [is_archived]: If non-null, filters repositories according to whether they are archived and not maintained}
 {- [is_fork]: If non-null, filters repositories according to whether they are forks of another repository}} *)
let repositories ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?before ?first
    ?last ?is_archived ?is_fork
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repositories" "RepositoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "privacy" "RepositoryPrivacy" Repository_privacy.jsont privacy;
        Field.opt "visibility" "RepositoryVisibility"
          Repository_visibility.jsont visibility;
        Field.opt "orderBy" "RepositoryOrder" Input.jsont
          (order_by : Types.repository_order option);
        Field.opt "affiliations" "[RepositoryAffiliation]"
          (Jsont.list Repository_affiliation.jsont)
          affiliations;
        Field.opt "ownerAffiliations" "[RepositoryAffiliation]"
          (Jsont.list Repository_affiliation.jsont)
          owner_affiliations;
        Field.opt "isLocked" "Boolean" Jsont.bool is_locked;
        Field.opt "hasIssuesEnabled" "Boolean" Jsont.bool has_issues_enabled;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "isArchived" "Boolean" Jsont.bool is_archived;
        Field.opt "isFork" "Boolean" Jsont.bool is_fork;
      ]
    sel

(** Find Repository.

{ul
 {- [name]: Name of Repository to find.}
 {- [follow_renames]: Follow repository renames. If disabled, a repository referenced by its old name will return an error.}} *)
let repository ~name ?follow_renames (sel : ('a, Types.repository) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "repository" "Repository" Field.named
    ~args:
      [
        Field.arg "name" "String!" Jsont.string name;
        Field.opt "followRenames" "Boolean" Jsont.bool follow_renames;
      ]
    sel

(** The HTTP URL for the owner. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the owner. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
