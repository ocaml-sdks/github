(** The union [RequestedReviewer].

Types that can be requested reviewers. *)

open Graphql_select

type t = Types.requested_reviewer

(** [on_bot sel] is [sel] on the objects of type [Bot], and [None] on the others. *)
let on_bot (sel : ('a, Types.bot) Selection.t) : ('a option, t) Selection.t =
  Field.on "Bot" [ "Bot" ] sel

(** [on_enterprise_team sel] is [sel] on the objects of type [EnterpriseTeam], and [None] on the others. *)
let on_enterprise_team (sel : ('a, Types.enterprise_team) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseTeam" [ "EnterpriseTeam" ] sel

(** [on_mannequin sel] is [sel] on the objects of type [Mannequin], and [None] on the others. *)
let on_mannequin (sel : ('a, Types.mannequin) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Mannequin" [ "Mannequin" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel

(** [on_actor sel] is [sel] on the objects that implement [Actor], and [None] on the others. *)
let on_actor (sel : ('a, Types.actor) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Actor" [ "Bot"; "Mannequin"; "User" ] sel

(** [on_agentic sel] is [sel] on the objects that implement [Agentic], and [None] on the others. *)
let on_agentic (sel : ('a, Types.agentic) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Agentic" [ "User" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Team" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Bot"; "EnterpriseTeam"; "Mannequin"; "Team"; "User" ] sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "User" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "User" ] sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner" [ "User" ] sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "User" ] sel

(** [on_repository_discussion_author sel] is [sel] on the objects that implement [RepositoryDiscussionAuthor], and [None] on the others. *)
let on_repository_discussion_author
    (sel : ('a, Types.repository_discussion_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionAuthor" [ "User" ] sel

(** [on_repository_discussion_comment_author sel] is [sel] on the objects that implement [RepositoryDiscussionCommentAuthor], and [None] on the others. *)
let on_repository_discussion_comment_author
    (sel : ('a, Types.repository_discussion_comment_author) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryDiscussionCommentAuthor" [ "User" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "User" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "User" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Team" ] sel

(** [on_team_review_requestable sel] is [sel] on the objects that implement [TeamReviewRequestable], and [None] on the others. *)
let on_team_review_requestable
    (sel : ('a, Types.team_review_requestable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "TeamReviewRequestable" [ "EnterpriseTeam"; "Team" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "Bot"; "Mannequin"; "User" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(bot : ('a, Types.bot) Selection.t option)
    ?(enterprise_team : ('a, Types.enterprise_team) Selection.t option)
    ?(mannequin : ('a, Types.mannequin) Selection.t option)
    ?(team : ('a, Types.team) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "Bot" [ "Bot" ]) bot;
      Option.map
        (Field.case "EnterpriseTeam" [ "EnterpriseTeam" ])
        enterprise_team;
      Option.map (Field.case "Mannequin" [ "Mannequin" ]) mannequin;
      Option.map (Field.case "Team" [ "Team" ]) team;
      Option.map (Field.case "User" [ "User" ]) user;
    ]
