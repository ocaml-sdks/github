(** The union [SearchResultItem].

The results of a search. *)

open Graphql_select

type t = Types.search_result_item

(** [on_app sel] is [sel] on the objects of type [App], and [None] on the others. *)
let on_app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.on "App" [ "App" ] sel

(** [on_discussion sel] is [sel] on the objects of type [Discussion], and [None] on the others. *)
let on_discussion (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Discussion" [ "Discussion" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_marketplace_listing sel] is [sel] on the objects of type [MarketplaceListing], and [None] on the others. *)
let on_marketplace_listing (sel : ('a, Types.marketplace_listing) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MarketplaceListing" [ "MarketplaceListing" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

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
  Field.on "Closable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_comment sel] is [sel] on the objects that implement [Comment], and [None] on the others. *)
let on_comment (sel : ('a, Types.comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Comment" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_deletable sel] is [sel] on the objects that implement [Deletable], and [None] on the others. *)
let on_deletable (sel : ('a, Types.deletable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Deletable" [ "Discussion"; "Issue" ] sel

(** [on_labelable sel] is [sel] on the objects that implement [Labelable], and [None] on the others. *)
let on_labelable (sel : ('a, Types.labelable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Labelable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_lockable sel] is [sel] on the objects that implement [Lockable], and [None] on the others. *)
let on_lockable (sel : ('a, Types.lockable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Lockable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Organization" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node"
    [
      "App";
      "Discussion";
      "Issue";
      "MarketplaceListing";
      "Organization";
      "PullRequest";
      "Repository";
      "User";
    ]
    sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Organization"; "Repository"; "User" ] sel

(** [on_profile_owner sel] is [sel] on the objects that implement [ProfileOwner], and [None] on the others. *)
let on_profile_owner (sel : ('a, Types.profile_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProfileOwner" [ "Organization"; "User" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Organization"; "Repository"; "User" ] sel

(** [on_project_v2_owner sel] is [sel] on the objects that implement [ProjectV2Owner], and [None] on the others. *)
let on_project_v2_owner (sel : ('a, Types.project_v2_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Owner"
    [ "Issue"; "Organization"; "PullRequest"; "User" ]
    sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Organization"; "Repository"; "User" ] sel

(** [on_reactable sel] is [sel] on the objects that implement [Reactable], and [None] on the others. *)
let on_reactable (sel : ('a, Types.reactable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Reactable" [ "Discussion"; "Issue"; "PullRequest" ] sel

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

(** [on_repository_info sel] is [sel] on the objects that implement [RepositoryInfo], and [None] on the others. *)
let on_repository_info (sel : ('a, Types.repository_info) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryInfo" [ "Repository" ] sel

(** [on_repository_node sel] is [sel] on the objects that implement [RepositoryNode], and [None] on the others. *)
let on_repository_node (sel : ('a, Types.repository_node) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryNode" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_repository_owner sel] is [sel] on the objects that implement [RepositoryOwner], and [None] on the others. *)
let on_repository_owner (sel : ('a, Types.repository_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "RepositoryOwner" [ "Organization"; "User" ] sel

(** [on_sponsorable sel] is [sel] on the objects that implement [Sponsorable], and [None] on the others. *)
let on_sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Sponsorable" [ "Organization"; "User" ] sel

(** [on_starrable sel] is [sel] on the objects that implement [Starrable], and [None] on the others. *)
let on_starrable (sel : ('a, Types.starrable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Starrable" [ "Repository" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable"
    [ "Discussion"; "Issue"; "PullRequest"; "Repository" ]
    sel

(** [on_subscribable_thread sel] is [sel] on the objects that implement [SubscribableThread], and [None] on the others. *)
let on_subscribable_thread (sel : ('a, Types.subscribable_thread) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SubscribableThread" [ "Issue" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable"
    [ "Issue"; "Organization"; "PullRequest"; "Repository"; "User" ]
    sel

(** [on_updatable sel] is [sel] on the objects that implement [Updatable], and [None] on the others. *)
let on_updatable (sel : ('a, Types.updatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Updatable" [ "Discussion"; "Issue"; "PullRequest" ] sel

(** [on_updatable_comment sel] is [sel] on the objects that implement [UpdatableComment], and [None] on the others. *)
let on_updatable_comment (sel : ('a, Types.updatable_comment) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UpdatableComment" [ "Issue"; "PullRequest" ] sel

(** [on_votable sel] is [sel] on the objects that implement [Votable], and [None] on the others. *)
let on_votable (sel : ('a, Types.votable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Votable" [ "Discussion" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(app : ('a, Types.app) Selection.t option)
    ?(discussion : ('a, Types.discussion) Selection.t option)
    ?(issue : ('a, Types.issue) Selection.t option)
    ?(marketplace_listing : ('a, Types.marketplace_listing) Selection.t option)
    ?(organization : ('a, Types.organization) Selection.t option)
    ?(pull_request : ('a, Types.pull_request) Selection.t option)
    ?(repository : ('a, Types.repository) Selection.t option)
    ?(user : ('a, Types.user) Selection.t option) ~(other : string -> 'a) () :
    ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "App" [ "App" ]) app;
      Option.map (Field.case "Discussion" [ "Discussion" ]) discussion;
      Option.map (Field.case "Issue" [ "Issue" ]) issue;
      Option.map
        (Field.case "MarketplaceListing" [ "MarketplaceListing" ])
        marketplace_listing;
      Option.map (Field.case "Organization" [ "Organization" ]) organization;
      Option.map (Field.case "PullRequest" [ "PullRequest" ]) pull_request;
      Option.map (Field.case "Repository" [ "Repository" ]) repository;
      Option.map (Field.case "User" [ "User" ]) user;
    ]
