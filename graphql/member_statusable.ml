(** The interface [MemberStatusable].

Entities that have members who can set status messages. *)

open Graphql_select

type t = Types.member_statusable

(** Get the status messages members of this entity have set that are either public or visible only to the organization.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for user statuses returned from the connection.}} *)
let member_statuses ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.user_status_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "memberStatuses" "UserStatusConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "UserStatusOrder" Input.jsont
          (order_by : Types.user_status_order option);
      ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [on_actor sel] is [sel] on the objects that implement [Actor], and [None] on the others. *)
let on_actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Actor" [ "Organization" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Organization"; "Team" ] sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization" ] sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner" [ "Organization" ] sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Organization" ] sel

(** [on_repository_discussion_author sel] is [sel] on the objects that implement [RepositoryDiscussionAuthor], and [None] on the others. *)
let on_repository_discussion_author
    (sel : ('a, Types.repository_discussion_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionAuthor" [ "Organization" ] sel

(** [on_repository_discussion_comment_author sel] is [sel] on the objects that implement [RepositoryDiscussionCommentAuthor], and [None] on the others. *)
let on_repository_discussion_comment_author
    (sel : ('a, Types.repository_discussion_comment_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionCommentAuthor" [ "Organization" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "Organization" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Team" ] sel

(** [on_team_review_requestable sel] is [sel] on the objects that implement [TeamReviewRequestable], and [None] on the others. *)
let on_team_review_requestable
    (sel : ('a, Types.team_review_requestable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamReviewRequestable" [ "Team" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "Organization" ] sel
