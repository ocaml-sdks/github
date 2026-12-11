(** The interface [RepositoryInfo].

A subset of repository info. *)

open Graphql_select

type t = Types.repository_info

(** Identifies the date and time when the repository was archived. *)
let archived_at : (Ptime.t option, t) Selection.t =
  Field.scalar "archivedAt" "DateTime" Field.named Scalar.date_time

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The description of the repository. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The description of the repository rendered to HTML. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** Returns how many forks there are of this repository in the whole network. *)
let fork_count : (int, t) Selection.t =
  Field.scalar "forkCount" "Int" Field.(non_null named) Scalar.small_int

(** Indicates if the repository has the Discussions feature enabled. *)
let has_discussions_enabled : (bool, t) Selection.t =
  Field.scalar "hasDiscussionsEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates if the repository has issues feature enabled. *)
let has_issues_enabled : (bool, t) Selection.t =
  Field.scalar "hasIssuesEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the repository has the Projects feature enabled. *)
let has_projects_enabled : (bool, t) Selection.t =
  Field.scalar "hasProjectsEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the repository has the pull requests feature enabled. *)
let has_pull_requests_enabled : (bool, t) Selection.t =
  Field.scalar "hasPullRequestsEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates if the repository displays a Sponsor button for financial contributions. *)
let has_sponsorships_enabled : (bool, t) Selection.t =
  Field.scalar "hasSponsorshipsEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates if the repository has wiki feature enabled. *)
let has_wiki_enabled : (bool, t) Selection.t =
  Field.scalar "hasWikiEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** The repository's URL. *)
let homepage_url : (Types.uri option, t) Selection.t =
  Field.scalar "homepageUrl" "URI" Field.named Uri.jsont

(** Indicates if the repository is unmaintained. *)
let is_archived : (bool, t) Selection.t =
  Field.scalar "isArchived" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the repository is a fork. *)
let is_fork : (bool, t) Selection.t =
  Field.scalar "isFork" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if a repository is either owned by an organization, or is a private fork of an organization repository. *)
let is_in_organization : (bool, t) Selection.t =
  Field.scalar "isInOrganization" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates if the repository has been locked or not. *)
let is_locked : (bool, t) Selection.t =
  Field.scalar "isLocked" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the repository is a mirror. *)
let is_mirror : (bool, t) Selection.t =
  Field.scalar "isMirror" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the repository is private or internal. *)
let is_private : (bool, t) Selection.t =
  Field.scalar "isPrivate" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the repository is a template that can be used to generate new repositories. *)
let is_template : (bool, t) Selection.t =
  Field.scalar "isTemplate" "Boolean" Field.(non_null named) Jsont.bool

(** The policy controlling who can create issues in this repository. *)
let issue_creation_policy : (Types.issue_creation_policy option, t) Selection.t
    =
  Field.scalar "issueCreationPolicy" "IssueCreationPolicy" Field.named
    Issue_creation_policy.jsont

(** The license associated with the repository *)
let license_info (sel : ('a, Types.license) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "licenseInfo" "License" Field.named sel

(** The reason the repository has been locked. *)
let lock_reason : (Types.repository_lock_reason option, t) Selection.t =
  Field.scalar "lockReason" "RepositoryLockReason" Field.named
    Repository_lock_reason.jsont

(** The repository's original mirror URL. *)
let mirror_url : (Types.uri option, t) Selection.t =
  Field.scalar "mirrorUrl" "URI" Field.named Uri.jsont

(** The name of the repository. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The repository's name with owner. *)
let name_with_owner : (string, t) Selection.t =
  Field.scalar "nameWithOwner" "String" Field.(non_null named) Jsont.string

(** The image used to represent this repository in Open Graph data. *)
let open_graph_image_url : (Types.uri, t) Selection.t =
  Field.scalar "openGraphImageUrl" "URI" Field.(non_null named) Uri.jsont

(** The User owner of the repository. *)
let owner (sel : ('a, Types.repository_owner) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "owner" "RepositoryOwner" Field.(non_null named) sel

(** The policy controlling who can create pull requests in this repository. *)
let pull_request_creation_policy :
    (Types.pull_request_creation_policy option, t) Selection.t =
  Field.scalar "pullRequestCreationPolicy" "PullRequestCreationPolicy"
    Field.named Pull_request_creation_policy.jsont

(** Identifies the date and time when the repository was last pushed to. *)
let pushed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "pushedAt" "DateTime" Field.named Scalar.date_time

(** The HTTP path for this repository *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** A description of the repository, rendered to HTML without any links in it.

{ul
 {- [limit]: How many characters to return.}} *)
let short_description_html ?limit () : (Types.html, t) Selection.t =
  Field.scalar "shortDescriptionHTML" "HTML"
    Field.(non_null named)
    ~args:[ Field.opt "limit" "Int" Scalar.small_int limit ]
    Html.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this repository *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Whether this repository has a custom image to use with Open Graph as opposed to being represented by the owner's avatar. *)
let uses_custom_open_graph_image : (bool, t) Selection.t =
  Field.scalar "usesCustomOpenGraphImage" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates the repository's visibility level. *)
let visibility : (Types.repository_visibility, t) Selection.t =
  Field.scalar "visibility" "RepositoryVisibility"
    Field.(non_null named)
    Repository_visibility.jsont

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "Repository" ] sel

(** [on_package_owner sel] is [sel] on the objects that implement [PackageOwner], and [None] on the others. *)
let on_package_owner (sel : ('a, Types.package_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PackageOwner" [ "Repository" ] sel

(** [on_project_owner sel] is [sel] on the objects that implement [ProjectOwner], and [None] on the others. *)
let on_project_owner (sel : ('a, Types.project_owner) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectOwner" [ "Repository" ] sel

(** [on_project_v2_recent sel] is [sel] on the objects that implement [ProjectV2Recent], and [None] on the others. *)
let on_project_v2_recent (sel : ('a, Types.project_v2_recent) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ProjectV2Recent" [ "Repository" ] sel

(** [on_starrable sel] is [sel] on the objects that implement [Starrable], and [None] on the others. *)
let on_starrable (sel : ('a, Types.starrable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Starrable" [ "Repository" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Repository" ] sel

(** [on_uniform_resource_locatable sel] is [sel] on the objects that implement [UniformResourceLocatable], and [None] on the others. *)
let on_uniform_resource_locatable
    (sel : ('a, Types.uniform_resource_locatable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UniformResourceLocatable" [ "Repository" ] sel
