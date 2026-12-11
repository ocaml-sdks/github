(** The interface [ProjectV2Owner].

Represents an owner of a project. *)

open Graphql_select

type t = Types.project_v2_owner

(** The Node ID of the ProjectV2Owner object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Find a project by number.

{ul
 {- [number]: The project number.}} *)
let project_v2 ~number (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectV2" "ProjectV2" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** A list of projects under the owner.

{ul
 {- [query]: A project to search for under the owner.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let projects_v2 ?query ?order_by ?min_permission_level ?after ?before ?first
    ?last (sel : ('a, Types.project_v2_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "ProjectV2Order" Input.jsont
          (order_by : Types.project_v2_order option);
        Field.opt "minPermissionLevel" "ProjectV2PermissionLevel"
          Project_v2_permission_level.jsont min_permission_level;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [on_actor sel] is [sel] on the objects that implement [Actor], and [None] on the others. *)
let on_actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Actor" [ "Organization"; "User" ] sel

(** [on_agentic sel] is [sel] on the objects that implement [Agentic], and [None] on the others. *)
let on_agentic (sel : ('a, Types.agentic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Agentic" [ "User" ] sel

(** [on_assignable sel] is [sel] on the objects that implement [Assignable], and [None] on the others. *)
let on_assignable (sel : ('a, Types.assignable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Assignable" [ "Issue"; "PullRequest" ] sel

(** [on_closable sel] is [sel] on the objects that implement [Closable], and [None] on the others. *)
let on_closable (sel : ('a, Types.closable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Closable" [ "Issue"; "PullRequest" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "Issue"; "PullRequest" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "Issue" ] sel

(** [on_labelable sel] is [sel] on the objects that implement [Labelable], and [None] on the others. *)
let on_labelable (sel : ('a, Types.labelable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Labelable" [ "Issue"; "PullRequest" ] sel

(** [on_lockable sel] is [sel] on the objects that implement [Lockable], and [None] on the others. *)
let on_lockable (sel : ('a, Types.lockable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Lockable" [ "Issue"; "PullRequest" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Organization" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Issue"; "Organization"; "PullRequest"; "User" ] sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization"; "User" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization"; "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization"; "User" ] sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Organization"; "User" ] sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable" [ "Issue"; "PullRequest" ] sel

(** [on_repository_discussion_author sel] is [sel] on the objects that implement [RepositoryDiscussionAuthor], and [None] on the others. *)
let on_repository_discussion_author
    (sel : ('a, Types.repository_discussion_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionAuthor" [ "Organization"; "User" ] sel

(** [on_repository_discussion_comment_author sel] is [sel] on the objects that implement [RepositoryDiscussionCommentAuthor], and [None] on the others. *)
let on_repository_discussion_comment_author
    (sel : ('a, Types.repository_discussion_comment_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionCommentAuthor" [ "Organization"; "User" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode" [ "Issue"; "PullRequest" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization"; "User" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "Organization"; "User" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Issue"; "PullRequest" ] sel

(** [on_subscribable_thread sel] is [sel] on the objects that implement [SubscribableThread], and [None] on the others. *)
let on_subscribable_thread (sel : ('a, Types.subscribable_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribableThread" [ "Issue" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [ "Issue"; "Organization"; "PullRequest"; "User" ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "Issue"; "PullRequest" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "Issue"; "PullRequest" ] sel
