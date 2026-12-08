(** The object type [Repository].

A repository contains the content for a project. *)

open Graphql_select

type t = Types.repository

(** Whether or not a pull request head branch that is behind its base branch can always be updated even if it is not required to be up to date before merging. *)
let allow_update_branch : (bool, t) Selection.t =
  Field.scalar "allowUpdateBranch" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the repository was archived. *)
let archived_at : (Ptime.t option, t) Selection.t =
  Field.scalar "archivedAt" "DateTime" Field.named Scalar.date_time

(** A list of users that can be assigned to issues in this repository.

{ul
 {- [query]: Filters users with query on user name and login.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let assignable_users ?query ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "assignableUsers" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Whether or not Auto-merge can be enabled on pull requests in this repository. *)
let auto_merge_allowed : (bool, t) Selection.t =
  Field.scalar "autoMergeAllowed" "Boolean" Field.(non_null named) Jsont.bool

(** A list of branch protection rules for this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let branch_protection_rules ?after ?before ?first ?last
    (sel : ('a, Types.branch_protection_rule_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "branchProtectionRules" "BranchProtectionRuleConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns the code of conduct for this repository *)
let code_of_conduct (sel : ('a, Types.code_of_conduct) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "codeOfConduct" "CodeOfConduct" Field.named sel

(** Information extracted from the repository's [CODEOWNERS] file.

{ul
 {- [ref_name]: The ref name used to return the associated [CODEOWNERS] file.}} *)
let codeowners ?ref_name (sel : ('a, Types.repository_codeowners) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "codeowners" "RepositoryCodeowners" Field.named
    ~args:[ Field.opt "refName" "String" Jsont.string ref_name ]
    sel

(** A list of collaborators associated with the repository.

{ul
 {- [affiliation]: Collaborators affiliation level with a repository.}
 {- [login]: The login of one specific collaborator.}
 {- [query]: Filters users with query on user name and login}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let collaborators ?affiliation ?login ?query ?after ?before ?first ?last
    (sel : ('a, Types.repository_collaborator_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "collaborators" "RepositoryCollaboratorConnection" Field.named
    ~args:
      [
        Field.opt "affiliation" "CollaboratorAffiliation"
          Collaborator_affiliation.jsont affiliation;
        Field.opt "login" "String" Jsont.string login;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of commit comments associated with the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let commit_comments ?after ?before ?first ?last
    (sel : ('a, Types.commit_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "commitComments" "CommitCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns a list of contact links associated to the repository *)
let contact_links (sel : ('a, Types.repository_contact_link) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "contactLinks" "RepositoryContactLink"
    Field.(list (non_null named))
    sel

(** Returns the contributing guidelines for this repository. *)
let contributing_guidelines
    (sel : ('a, Types.contributing_guidelines) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "contributingGuidelines" "ContributingGuidelines" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The Ref associated with the repository's default branch. *)
let default_branch_ref (sel : ('a, Types.ref_2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "defaultBranchRef" "Ref" Field.named sel

(** Whether or not branches are automatically deleted when merged in this repository. *)
let delete_branch_on_merge : (bool, t) Selection.t =
  Field.scalar "deleteBranchOnMerge" "Boolean" Field.(non_null named) Jsont.bool

(** A list of dependency manifests contained in the repository

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [with_dependencies]: Flag to scope to only manifests with dependencies}
 {- [dependencies_first]: Number of dependencies to fetch}
 {- [dependencies_after]: Cursor to paginate dependencies}} *)
let dependency_graph_manifests ?after ?before ?first ?last ?with_dependencies
    ?dependencies_first ?dependencies_after
    (sel : ('a, Types.dependency_graph_manifest_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "dependencyGraphManifests" "DependencyGraphManifestConnection"
    Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "withDependencies" "Boolean" Jsont.bool with_dependencies;
        Field.opt "dependenciesFirst" "Int" Scalar.small_int dependencies_first;
        Field.opt "dependenciesAfter" "String" Jsont.string dependencies_after;
      ]
    sel

(** A list of deploy keys that are on this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let deploy_keys ?after ?before ?first ?last
    (sel : ('a, Types.deploy_key_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "deployKeys" "DeployKeyConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Deployments associated with the repository

{ul
 {- [environments]: Environments to list deployments for}
 {- [order_by]: Ordering options for deployments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let deployments ?environments ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.deployment_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "deployments" "DeploymentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "environments" "[String!]" (Jsont.list Jsont.string)
          environments;
        Field.opt "orderBy" "DeploymentOrder" Input.jsont
          (order_by : Types.deployment_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The description of the repository. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The description of the repository rendered to HTML. *)
let description_html : (Types.html, t) Selection.t =
  Field.scalar "descriptionHTML" "HTML" Field.(non_null named) Html.jsont

(** Returns a single discussion from the current repository by number.

{ul
 {- [number]: The number for the discussion to be returned.}} *)
let discussion ~number (sel : ('a, Types.discussion) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "discussion" "Discussion" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** A list of discussion categories that are available in the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [filter_by_assignable]: Filter by categories that are assignable by the viewer.}} *)
let discussion_categories ?after ?before ?first ?last ?filter_by_assignable
    (sel : ('a, Types.discussion_category_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discussionCategories" "DiscussionCategoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "filterByAssignable" "Boolean" Jsont.bool filter_by_assignable;
      ]
    sel

(** A discussion category by slug.

{ul
 {- [slug]: The slug of the discussion category to be returned.}} *)
let discussion_category ~slug
    (sel : ('a, Types.discussion_category) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "discussionCategory" "DiscussionCategory" Field.named
    ~args:[ Field.arg "slug" "String!" Jsont.string slug ]
    sel

(** A list of discussions that have been opened in the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [category_id]: Only include discussions that belong to the category with this ID.}
 {- [states]: A list of states to filter the discussions by.}
 {- [order_by]: Ordering options for discussions returned from the connection.}
 {- [answered]: Only show answered or unanswered discussions}} *)
let discussions ?after ?before ?first ?last ?category_id ?states ?order_by
    ?answered (sel : ('a, Types.discussion_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "discussions" "DiscussionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "categoryId" "ID" Id.jsont category_id;
        Field.opt "states" "[DiscussionState!]"
          (Jsont.list Discussion_state.jsont)
          states;
        Field.opt "orderBy" "DiscussionOrder" Input.jsont
          (order_by : Types.discussion_order option);
        Field.opt "answered" "Boolean" Jsont.bool answered;
      ]
    sel

(** The number of kilobytes this repository occupies on disk. *)
let disk_usage : (int64 option, t) Selection.t =
  Field.scalar "diskUsage" "Int" Field.named Scalar.int

(** Returns a single active environment from the current repository by name.

{ul
 {- [name]: The name of the environment to be returned.}} *)
let environment ~name (sel : ('a, Types.environment) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "environment" "Environment" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** A list of environments that are in this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the environments}
 {- [pinned_environment_filter]: Filter to control pinned environments return}
 {- [names]: The names of the environments to be returned.}} *)
let environments ?after ?before ?first ?last ?order_by
    ?pinned_environment_filter ?names
    (sel : ('a, Types.environment_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "environments" "EnvironmentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "Environments" Input.jsont
          (order_by : Types.environments option);
        Field.opt "pinnedEnvironmentFilter" "EnvironmentPinnedFilterField"
          Environment_pinned_filter_field.jsont pinned_environment_filter;
        Field.opt "names" "[String!]" (Jsont.list Jsont.string) names;
      ]
    sel

(** Returns how many forks there are of this repository in the whole network. *)
let fork_count : (int, t) Selection.t =
  Field.scalar "forkCount" "Int" Field.(non_null named) Scalar.small_int

(** Whether this repository allows forks. *)
let forking_allowed : (bool, t) Selection.t =
  Field.scalar "forkingAllowed" "Boolean" Field.(non_null named) Jsont.bool

(** A list of direct forked repositories.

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
 {- [last]: Returns the last {e n} elements from the list.}} *)
let forks ?privacy ?visibility ?order_by ?affiliations ?owner_affiliations
    ?is_locked ?has_issues_enabled ?after ?before ?first ?last
    (sel : ('a, Types.repository_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "forks" "RepositoryConnection"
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
      ]
    sel

(** Identifies the primary key from the database as a BigInt. *)
let full_database_id : (int64 option, t) Selection.t =
  Field.scalar "fullDatabaseId" "BigInt" Field.named Scalar.big_int

(** The funding links for this repository *)
let funding_links (sel : ('a, Types.funding_link) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "fundingLinks" "FundingLink"
    Field.(non_null (list (non_null named)))
    sel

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

(** Whether vulnerability alerts are enabled for the repository. *)
let has_vulnerability_alerts_enabled : (bool, t) Selection.t =
  Field.scalar "hasVulnerabilityAlertsEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Indicates if the repository has wiki feature enabled. *)
let has_wiki_enabled : (bool, t) Selection.t =
  Field.scalar "hasWikiEnabled" "Boolean" Field.(non_null named) Jsont.bool

(** The repository's URL. *)
let homepage_url : (Types.uri option, t) Selection.t =
  Field.scalar "homepageUrl" "URI" Field.named Uri.jsont

(** The Node ID of the Repository object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The interaction ability settings for this repository. *)
let interaction_ability
    (sel : ('a, Types.repository_interaction_ability) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "interactionAbility" "RepositoryInteractionAbility" Field.named sel

(** Indicates if the repository is unmaintained. *)
let is_archived : (bool, t) Selection.t =
  Field.scalar "isArchived" "Boolean" Field.(non_null named) Jsont.bool

(** Returns true if the viewer can create a blank issue in this repository *)
let is_blank_issues_enabled : (bool, t) Selection.t =
  Field.scalar "isBlankIssuesEnabled" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Returns whether or not this repository disabled. *)
let is_disabled : (bool, t) Selection.t =
  Field.scalar "isDisabled" "Boolean" Field.(non_null named) Jsont.bool

(** Returns whether or not this repository is empty. *)
let is_empty : (bool, t) Selection.t =
  Field.scalar "isEmpty" "Boolean" Field.(non_null named) Jsont.bool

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

(** Returns true if this repository has a security policy *)
let is_security_policy_enabled : (bool option, t) Selection.t =
  Field.scalar "isSecurityPolicyEnabled" "Boolean" Field.named Jsont.bool

(** Identifies if the repository is a template that can be used to generate new repositories. *)
let is_template : (bool, t) Selection.t =
  Field.scalar "isTemplate" "Boolean" Field.(non_null named) Jsont.bool

(** Is this repository a user configuration repository? *)
let is_user_configuration_repository : (bool, t) Selection.t =
  Field.scalar "isUserConfigurationRepository" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Returns a single issue from the current repository by number.

{ul
 {- [number]: The number for the issue to be returned.}} *)
let issue ~number (sel : ('a, Types.issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issue" "Issue" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** The policy controlling who can create issues in this repository. *)
let issue_creation_policy : (Types.issue_creation_policy option, t) Selection.t
    =
  Field.scalar "issueCreationPolicy" "IssueCreationPolicy" Field.named
    Issue_creation_policy.jsont

(** A list of the repository's issue fields, inherited from the repository's owner

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for issue fields returned from the connection.}} *)
let issue_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_fields_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueFields" "IssueFieldsConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IssueFieldOrder" Input.jsont
          (order_by : Types.issue_field_order option);
      ]
    sel

(** Returns a single issue-like object from the current repository by number.

{ul
 {- [number]: The number for the issue to be returned.}} *)
let issue_or_pull_request ~number
    (sel : ('a, Types.issue_or_pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueOrPullRequest" "IssueOrPullRequest" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** Returns a list of issue templates associated to the repository *)
let issue_templates (sel : ('a, Types.issue_template) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "issueTemplates" "IssueTemplate" Field.(list (non_null named)) sel

(** Returns a single issue type by name

{ul
 {- [name]: Issue type name.}} *)
let issue_type ~name (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueType" "IssueType" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** A list of the repository's issue types

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for issue types returned from the connection.}} *)
let issue_types ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_type_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "issueTypes" "IssueTypeConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "IssueTypeOrder" Input.jsont
          (order_by : Types.issue_type_order option);
      ]
    sel

(** A list of issues that have been opened in the repository.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let issues ?order_by ?labels ?states ?filter_by ?after ?before ?first ?last
    (sel : ('a, Types.issue_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "issues" "IssueConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "states" "[IssueState!]" (Jsont.list Issue_state.jsont) states;
        Field.opt "filterBy" "IssueFilters" Input.jsont
          (filter_by : Types.issue_filters option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns a single label by name

{ul
 {- [name]: Label name}} *)
let label ~name (sel : ('a, Types.label) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "label" "Label" Field.named
    ~args:[ Field.arg "name" "String!" Jsont.string name ]
    sel

(** A list of labels associated with the repository.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: If provided, searches labels by name and description.}} *)
let labels ?order_by ?after ?before ?first ?last ?query
    (sel : ('a, Types.label_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "labels" "LabelConnection" Field.named
    ~args:
      [
        Field.opt "orderBy" "LabelOrder" Input.jsont
          (order_by : Types.label_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** A list containing a breakdown of the language composition of the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let languages ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.language_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "languages" "LanguageConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "LanguageOrder" Input.jsont
          (order_by : Types.language_order option);
      ]
    sel

(** Get the latest release for the repository if one exists. *)
let latest_release (sel : ('a, Types.release) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "latestRelease" "Release" Field.named sel

(** The license associated with the repository *)
let license_info (sel : ('a, Types.license) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "licenseInfo" "License" Field.named sel

(** The reason the repository has been locked. *)
let lock_reason : (Types.repository_lock_reason option, t) Selection.t =
  Field.scalar "lockReason" "RepositoryLockReason" Field.named
    Repository_lock_reason.jsont

(** A list of Users that can be mentioned in the context of the repository.

{ul
 {- [query]: Filters users with query on user name and login}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let mentionable_users ?query ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "mentionableUsers" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Whether or not PRs are merged with a merge commit on this repository. *)
let merge_commit_allowed : (bool, t) Selection.t =
  Field.scalar "mergeCommitAllowed" "Boolean" Field.(non_null named) Jsont.bool

(** How the default commit message will be generated when merging a pull request. *)
let merge_commit_message : (Types.merge_commit_message, t) Selection.t =
  Field.scalar "mergeCommitMessage" "MergeCommitMessage"
    Field.(non_null named)
    Merge_commit_message.jsont

(** How the default commit title will be generated when merging a pull request. *)
let merge_commit_title : (Types.merge_commit_title, t) Selection.t =
  Field.scalar "mergeCommitTitle" "MergeCommitTitle"
    Field.(non_null named)
    Merge_commit_title.jsont

(** The merge queue for a specified branch, otherwise the default branch if not provided.

{ul
 {- [branch]: The name of the branch to get the merge queue for. Case sensitive.}} *)
let merge_queue ?branch (sel : ('a, Types.merge_queue) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mergeQueue" "MergeQueue" Field.named
    ~args:[ Field.opt "branch" "String" Jsont.string branch ]
    sel

(** Returns a single milestone from the current repository by number.

{ul
 {- [number]: The number for the milestone to be returned.}} *)
let milestone ~number (sel : ('a, Types.milestone) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "milestone" "Milestone" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** A list of milestones associated with the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [states]: Filter by the state of the milestones.}
 {- [order_by]: Ordering options for milestones.}
 {- [query]: Filters milestones with a query on the title}} *)
let milestones ?after ?before ?first ?last ?states ?order_by ?query
    (sel : ('a, Types.milestone_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "milestones" "MilestoneConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "states" "[MilestoneState!]"
          (Jsont.list Milestone_state.jsont)
          states;
        Field.opt "orderBy" "MilestoneOrder" Input.jsont
          (order_by : Types.milestone_order option);
        Field.opt "query" "String" Jsont.string query;
      ]
    sel

(** The repository's original mirror URL. *)
let mirror_url : (Types.uri option, t) Selection.t =
  Field.scalar "mirrorUrl" "URI" Field.named Uri.jsont

(** The name of the repository. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The repository's name with owner. *)
let name_with_owner : (string, t) Selection.t =
  Field.scalar "nameWithOwner" "String" Field.(non_null named) Jsont.string

(** A Git object in the repository

{ul
 {- [oid]: The Git object ID}
 {- [expression]: A Git revision expression suitable for rev-parse}} *)
let object_ ?oid ?expression (sel : ('a, Types.git_object) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "object" "GitObject" Field.named
    ~args:
      [
        Field.opt "oid" "GitObjectID" Git_object_id.jsont oid;
        Field.opt "expression" "String" Jsont.string expression;
      ]
    sel

(** The image used to represent this repository in Open Graph data. *)
let open_graph_image_url : (Types.uri, t) Selection.t =
  Field.scalar "openGraphImageUrl" "URI" Field.(non_null named) Uri.jsont

(** The User owner of the repository. *)
let owner (sel : ('a, Types.repository_owner) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "owner" "RepositoryOwner" Field.(non_null named) sel

(** A list of packages under the owner.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [names]: Find packages by their names.}
 {- [repository_id]: Find packages in a repository by ID.}
 {- [package_type]: Filter registry package by type.}
 {- [order_by]: Ordering of the returned packages.}} *)
let packages ?after ?before ?first ?last ?names ?repository_id ?package_type
    ?order_by (sel : ('a, Types.package_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "packages" "PackageConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "names" "[String]" (Jsont.list Jsont.string) names;
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "packageType" "PackageType" Package_type.jsont package_type;
        Field.opt "orderBy" "PackageOrder" Input.jsont
          (order_by : Types.package_order option);
      ]
    sel

(** The repository parent, if this is a fork. *)
let parent (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "parent" "Repository" Field.named sel

(** A list of discussions that have been pinned in this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinned_discussions ?after ?before ?first ?last
    (sel : ('a, Types.pinned_discussion_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "pinnedDiscussions" "PinnedDiscussionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of pinned environments for this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for the environments}} *)
let pinned_environments ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.pinned_environment_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pinnedEnvironments" "PinnedEnvironmentConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "PinnedEnvironmentOrder" Input.jsont
          (order_by : Types.pinned_environment_order option);
      ]
    sel

(** An ordered list of the repository owner's issue fields pinned to issues when no type is selected.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: The order in which to return pinned issue fields.}} *)
let pinned_issue_fields ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.issue_fields_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pinnedIssueFields" "IssueFieldsConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "PinnedIssueFieldOrder" Input.jsont
          (order_by : Types.pinned_issue_field_order option);
      ]
    sel

(** A list of pinned issues for this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pinned_issues ?after ?before ?first ?last
    (sel : ('a, Types.pinned_issue_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pinnedIssues" "PinnedIssueConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Returns information about the availability of certain features and limits based on the repository's billing plan. *)
let plan_features (sel : ('a, Types.repository_plan_features) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "planFeatures" "RepositoryPlanFeatures" Field.(non_null named) sel

(** The planning statuses issues in this repository can be in, or null when issue statuses aren't available for this repository or viewer. Planning statuses are returned in display order. Issue statuses are in public preview and subject to change. They're rolling out gradually, so they might not be available in your repositories yet.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let planning_statuses ?after ?before ?first ?last
    (sel : ('a, Types.planning_status_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "planningStatuses" "PlanningStatusConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The primary language of the repository's code. *)
let primary_language (sel : ('a, Types.language) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "primaryLanguage" "Language" Field.named sel

include (
  struct
    let project ~number (sel : ('a, Types.project) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "project" "Project" Field.named
        ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
        sel
  end :
    sig
      val project :
        number:int ->
        ('a, Types.project) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Find project by number.

{ul
 {- [number]: The project number to find.}} *)
    end)

(** Finds and returns the Project according to the provided Project number.

{ul
 {- [number]: The Project number.}} *)
let project_v2 ~number (sel : ('a, Types.project_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "projectV2" "ProjectV2" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

include (
  struct
    let projects ?order_by ?search ?states ?after ?before ?first ?last
        (sel : ('a, Types.project_connection) Selection.t) : ('a, t) Selection.t
        =
      Field.obj "projects" "ProjectConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "orderBy" "ProjectOrder" Input.jsont
              (order_by : Types.project_order option);
            Field.opt "search" "String" Jsont.string search;
            Field.opt "states" "[ProjectState!]"
              (Jsont.list Project_state.jsont)
              states;
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val projects :
        ?order_by:Types.project_order ->
        ?search:string ->
        ?states:Types.project_state list ->
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.project_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** A list of projects under the owner.

{ul
 {- [order_by]: Ordering options for projects returned from the connection}
 {- [search]: Query to search projects by, currently only searching by name.}
 {- [states]: A list of states to filter the projects by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** The HTTP path listing the repository's projects *)
let projects_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "projectsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL listing the repository's projects *)
let projects_url : (Types.uri, t) Selection.t =
  Field.scalar "projectsUrl" "URI" Field.(non_null named) Uri.jsont

(** List of projects linked to this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [query]: A project to search for linked to the repo.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}} *)
let projects_v2 ?after ?before ?first ?last ?query ?order_by
    ?min_permission_level (sel : ('a, Types.project_v2_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "projectsV2" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "query" "String" Jsont.string query;
        Field.opt "orderBy" "ProjectV2Order" Input.jsont
          (order_by : Types.project_v2_order option);
        Field.opt "minPermissionLevel" "ProjectV2PermissionLevel"
          Project_v2_permission_level.jsont min_permission_level;
      ]
    sel

(** Returns a single pull request from the current repository by number.

{ul
 {- [number]: The number for the pull request to be returned.}} *)
let pull_request ~number (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequest" "PullRequest" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** The pull request creation cap configuration for this repository. Only visible to repository maintainers and administrators. *)
let pull_request_creation_cap_config
    (sel : ('a, Types.pull_request_creation_cap_config) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "pullRequestCreationCapConfig" "PullRequestCreationCapConfig"
    Field.named sel

(** The policy controlling who can create pull requests in this repository. *)
let pull_request_creation_policy :
    (Types.pull_request_creation_policy option, t) Selection.t =
  Field.scalar "pullRequestCreationPolicy" "PullRequestCreationPolicy"
    Field.named Pull_request_creation_policy.jsont

(** Returns a list of pull request templates associated to the repository *)
let pull_request_templates (sel : ('a, Types.pull_request_template) Selection.t)
    : ('a list option, t) Selection.t =
  Field.obj "pullRequestTemplates" "PullRequestTemplate"
    Field.(list (non_null named))
    sel

(** A list of pull requests that have been opened in the repository.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by ?after
    ?before ?first ?last (sel : ('a, Types.pull_request_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "pullRequests" "PullRequestConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "states" "[PullRequestState!]"
          (Jsont.list Pull_request_state.jsont)
          states;
        Field.opt "labels" "[String!]" (Jsont.list Jsont.string) labels;
        Field.opt "headRefName" "String" Jsont.string head_ref_name;
        Field.opt "baseRefName" "String" Jsont.string base_ref_name;
        Field.opt "orderBy" "IssueOrder" Input.jsont
          (order_by : Types.issue_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the date and time when the repository was last pushed to. *)
let pushed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "pushedAt" "DateTime" Field.named Scalar.date_time

(** Whether or not rebase-merging is enabled on this repository. *)
let rebase_merge_allowed : (bool, t) Selection.t =
  Field.scalar "rebaseMergeAllowed" "Boolean" Field.(non_null named) Jsont.bool

(** Recent projects that this user has modified in the context of the owner.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let recent_projects ?after ?before ?first ?last
    (sel : ('a, Types.project_v2_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "recentProjects" "ProjectV2Connection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Fetch a given ref from the repository

{ul
 {- [qualified_name]: The ref to retrieve. Fully qualified matches are checked in order ([refs/heads/master]) before falling back onto checks for short name matches ([master]).}} *)
let ref ~qualified_name (sel : ('a, Types.ref_2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "ref" "Ref" Field.named
    ~args:[ Field.arg "qualifiedName" "String!" Jsont.string qualified_name ]
    sel

(** Fetch a list of refs from the repository

{ul
 {- [query]: Filters refs with query on name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [ref_prefix]: A ref name prefix like [refs/heads/], [refs/tags/], etc.}
 {- [direction]: DEPRECATED: use orderBy. The ordering direction.}
 {- [order_by]: Ordering options for refs returned from the connection.}} *)
let refs ?query ?after ?before ?first ?last ~ref_prefix ?direction ?order_by
    (sel : ('a, Types.ref_connection) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "refs" "RefConnection" Field.named
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.arg "refPrefix" "String!" Jsont.string ref_prefix;
        Field.opt "direction" "OrderDirection" Order_direction.jsont direction;
        Field.opt "orderBy" "RefOrder" Input.jsont
          (order_by : Types.ref_order option);
      ]
    sel

(** Lookup a single release given various criteria.

{ul
 {- [tag_name]: The name of the Tag the Release was created from}} *)
let release ~tag_name (sel : ('a, Types.release) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "release" "Release" Field.named
    ~args:[ Field.arg "tagName" "String!" Jsont.string tag_name ]
    sel

(** List of releases which are dependent on this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let releases ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.release_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "releases" "ReleaseConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ReleaseOrder" Input.jsont
          (order_by : Types.release_order option);
      ]
    sel

(** The repository's Copilot code review settings. Requires repository administration access. *)
let repository_copilot_code_review_settings
    (sel : ('a, Types.repository_copilot_code_review_settings) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryCopilotCodeReviewSettings"
    "RepositoryCopilotCodeReviewSettings" Field.named sel

(** A custom property value for the repository.

{ul
 {- [property_name]: The name of the custom property to retrieve the value for.}} *)
let repository_custom_property_value ~property_name
    (sel : ('a, Types.repository_custom_property_value) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "repositoryCustomPropertyValue" "RepositoryCustomPropertyValue"
    Field.named
    ~args:[ Field.arg "propertyName" "String!" Jsont.string property_name ]
    sel

(** A list of custom properties and their associated values for a repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let repository_custom_property_values ?after ?before ?first ?last
    (sel : ('a, Types.repository_custom_property_value_connection) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "repositoryCustomPropertyValues"
    "RepositoryCustomPropertyValueConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of applied repository-topic associations for this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let repository_topics ?after ?before ?first ?last
    (sel : ('a, Types.repository_topic_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryTopics" "RepositoryTopicConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The HTTP path for this repository *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Returns a single ruleset from the current repository by ID.

{ul
 {- [include_parents]: Include rulesets configured at higher levels that apply to this repository}
 {- [database_id]: The ID of the ruleset to be returned.}} *)
let ruleset ?include_parents ~database_id
    (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "ruleset" "RepositoryRuleset" Field.named
    ~args:
      [
        Field.opt "includeParents" "Boolean" Jsont.bool include_parents;
        Field.arg "databaseId" "Int!" Scalar.int database_id;
      ]
    sel

(** A list of rulesets for this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [include_parents]: Return rulesets configured at higher levels that apply to this repository}
 {- [targets]: Return rulesets that apply to the specified target}} *)
let rulesets ?after ?before ?first ?last ?include_parents ?targets
    (sel : ('a, Types.repository_ruleset_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "rulesets" "RepositoryRulesetConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "includeParents" "Boolean" Jsont.bool include_parents;
        Field.opt "targets" "[RepositoryRulesetTarget!]"
          (Jsont.list Repository_ruleset_target.jsont)
          targets;
      ]
    sel

(** The security policy URL. *)
let security_policy_url : (Types.uri option, t) Selection.t =
  Field.scalar "securityPolicyUrl" "URI" Field.named Uri.jsont

(** A description of the repository, rendered to HTML without any links in it.

{ul
 {- [limit]: How many characters to return.}} *)
let short_description_html ?limit () : (Types.html, t) Selection.t =
  Field.scalar "shortDescriptionHTML" "HTML"
    Field.(non_null named)
    ~args:[ Field.opt "limit" "Int" Scalar.small_int limit ]
    Html.jsont

(** Whether or not squash-merging is enabled on this repository. *)
let squash_merge_allowed : (bool, t) Selection.t =
  Field.scalar "squashMergeAllowed" "Boolean" Field.(non_null named) Jsont.bool

(** How the default commit message will be generated when squash merging a pull request. *)
let squash_merge_commit_message :
    (Types.squash_merge_commit_message, t) Selection.t =
  Field.scalar "squashMergeCommitMessage" "SquashMergeCommitMessage"
    Field.(non_null named)
    Squash_merge_commit_message.jsont

(** How the default commit title will be generated when squash merging a pull request. *)
let squash_merge_commit_title : (Types.squash_merge_commit_title, t) Selection.t
    =
  Field.scalar "squashMergeCommitTitle" "SquashMergeCommitTitle"
    Field.(non_null named)
    Squash_merge_commit_title.jsont

include (
  struct
    let squash_pr_title_used_as_default : (bool, t) Selection.t =
      Field.scalar "squashPrTitleUsedAsDefault" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val squash_pr_title_used_as_default : (bool, t) Selection.t
      [@@ocaml.deprecated
        "`squashPrTitleUsedAsDefault` will be removed. Use \
         `Repository.squashMergeCommitTitle` instead. Removal on 2023-04-01 \
         UTC."]
      (** Whether a squash merge commit can use the pull request title as default. *)
    end)

(** The SSH URL to clone this repository *)
let ssh_url : (Types.git_ssh_remote, t) Selection.t =
  Field.scalar "sshUrl" "GitSSHRemote"
    Field.(non_null named)
    Git_ssh_remote.jsont

(** Returns a count of how many stargazers there are on this object *)
let stargazer_count : (int, t) Selection.t =
  Field.scalar "stargazerCount" "Int" Field.(non_null named) Scalar.small_int

(** A list of users who have starred this starrable.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let stargazers ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.stargazer_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "stargazers" "StargazerConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "StarOrder" Input.jsont
          (order_by : Types.star_order option);
      ]
    sel

(** Returns a list of all submodules in this repository parsed from the .gitmodules file as of the default branch's HEAD commit.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let submodules ?after ?before ?first ?last
    (sel : ('a, Types.submodule_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "submodules" "SubmoduleConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** A list of suggested actors that can be attributed to content in this repository.

{ul
 {- [query]: Search actors with query on user name and login.}
 {- [login_names]: A comma separated list of login names to filter actors by. Only the first 10 logins will be used.}
 {- [capabilities]: A list of capabilities to filter actors by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let suggested_actors ?query ?login_names ~capabilities ?after ?before ?first
    ?last (sel : ('a, Types.actor_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "suggestedActors" "ActorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "query" "String" Jsont.string query;
        Field.opt "loginNames" "String" Jsont.string login_names;
        Field.arg "capabilities" "[RepositorySuggestedActorFilter!]!"
          (Jsont.list Repository_suggested_actor_filter.jsont)
          capabilities;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Temporary authentication token for cloning this repository. *)
let temp_clone_token : (string option, t) Selection.t =
  Field.scalar "tempCloneToken" "String" Field.named Jsont.string

(** The repository from which this repository was generated, if any. *)
let template_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "templateRepository" "Repository" Field.named sel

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

(** Indicates whether the viewer has admin permissions on this repository. *)
let viewer_can_administer : (bool, t) Selection.t =
  Field.scalar "viewerCanAdminister" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether the current user can create issues in this repository. *)
let viewer_can_create_issues : (bool, t) Selection.t =
  Field.scalar "viewerCanCreateIssues" "Boolean"
    Field.(non_null named)
    Jsont.bool

include (
  struct
    let viewer_can_create_projects : (bool, t) Selection.t =
      Field.scalar "viewerCanCreateProjects" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val viewer_can_create_projects : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Can the current viewer create new projects on this owner. *)
    end)

(** Indicates whether the current user can see issue fields in this repository *)
let viewer_can_see_issue_fields : (bool, t) Selection.t =
  Field.scalar "viewerCanSeeIssueFields" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Check if the viewer is able to change their subscription status for the repository. *)
let viewer_can_subscribe : (bool, t) Selection.t =
  Field.scalar "viewerCanSubscribe" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether the viewer can update the topics of this repository. *)
let viewer_can_update_topics : (bool, t) Selection.t =
  Field.scalar "viewerCanUpdateTopics" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The content warning for this repository for the viewer. *)
let viewer_content_warning (sel : ('a, Types.content_warning) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "viewerContentWarning" "ContentWarning" Field.named sel

(** The last commit email for the viewer. *)
let viewer_default_commit_email : (string option, t) Selection.t =
  Field.scalar "viewerDefaultCommitEmail" "String" Field.named Jsont.string

(** The last used merge method by the viewer or the default for the repository. *)
let viewer_default_merge_method :
    (Types.pull_request_merge_method, t) Selection.t =
  Field.scalar "viewerDefaultMergeMethod" "PullRequestMergeMethod"
    Field.(non_null named)
    Pull_request_merge_method.jsont

(** Returns a boolean indicating whether the viewing user has starred this starrable. *)
let viewer_has_starred : (bool, t) Selection.t =
  Field.scalar "viewerHasStarred" "Boolean" Field.(non_null named) Jsont.bool

(** The users permission level on the repository. Will return null if authenticated as an GitHub App. *)
let viewer_permission : (Types.repository_permission option, t) Selection.t =
  Field.scalar "viewerPermission" "RepositoryPermission" Field.named
    Repository_permission.jsont

(** A list of emails this viewer can commit with. *)
let viewer_possible_commit_emails : (string list option, t) Selection.t =
  Field.scalar "viewerPossibleCommitEmails" "String"
    Field.(list (non_null named))
    Jsont.string

(** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
let viewer_subscription : (Types.subscription_state option, t) Selection.t =
  Field.scalar "viewerSubscription" "SubscriptionState" Field.named
    Subscription_state.jsont

(** Indicates the repository's visibility level. *)
let visibility : (Types.repository_visibility, t) Selection.t =
  Field.scalar "visibility" "RepositoryVisibility"
    Field.(non_null named)
    Repository_visibility.jsont

(** Returns a single vulnerability alert from the current repository by number.

{ul
 {- [number]: The number for the vulnerability alert to be returned.}} *)
let vulnerability_alert ~number
    (sel : ('a, Types.repository_vulnerability_alert) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "vulnerabilityAlert" "RepositoryVulnerabilityAlert" Field.named
    ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
    sel

(** A list of vulnerability alerts that are on this repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [states]: Filter by the state of the alert}
 {- [dependency_scopes]: Filter by the scope of the alert's dependency}
 {- [classifications]: Filter by the classification of the alert's associated security advisory}} *)
let vulnerability_alerts ?after ?before ?first ?last ?states ?dependency_scopes
    ?classifications
    (sel : ('a, Types.repository_vulnerability_alert_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "vulnerabilityAlerts" "RepositoryVulnerabilityAlertConnection"
    Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "states" "[RepositoryVulnerabilityAlertState!]"
          (Jsont.list Repository_vulnerability_alert_state.jsont)
          states;
        Field.opt "dependencyScopes"
          "[RepositoryVulnerabilityAlertDependencyScope!]"
          (Jsont.list Repository_vulnerability_alert_dependency_scope.jsont)
          dependency_scopes;
        Field.opt "classifications" "[SecurityAdvisoryClassification!]"
          (Jsont.list Security_advisory_classification.jsont)
          classifications;
      ]
    sel

(** A list of users watching the repository.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let watchers ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "watchers" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Whether contributors are required to sign off on web-based commits in this repository. *)
let web_commit_signoff_required : (bool, t) Selection.t =
  Field.scalar "webCommitSignoffRequired" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** [assignable_users] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: Filters users with query on user name and login.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let assignable_users_paged ?query ?after ?first
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> assignable_users ?query ?after ?first (Connection.page sel))
    after

(** [branch_protection_rules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let branch_protection_rules_paged ?after ?first
    (sel : ('a, Types.branch_protection_rule) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> branch_protection_rules ?after ?first (Connection.page sel))
    after

(** [collaborators] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [affiliation]: Collaborators affiliation level with a repository.}
 {- [login]: The login of one specific collaborator.}
 {- [query]: Filters users with query on user name and login}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let collaborators_paged ?affiliation ?login ?query ?after ?first
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (collaborators ?affiliation ?login ?query ?after ?first
           (Connection.page sel)))
    after

(** [commit_comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let commit_comments_paged ?after ?first
    (sel : ('a, Types.commit_comment) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Repository"
    (fun after -> commit_comments ?after ?first (Connection.page sel))
    after

(** [dependency_graph_manifests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [with_dependencies]: Flag to scope to only manifests with dependencies}
 {- [dependencies_first]: Number of dependencies to fetch}
 {- [dependencies_after]: Cursor to paginate dependencies}} *)
let dependency_graph_manifests_paged ?after ?first ?with_dependencies
    ?dependencies_first ?dependencies_after
    (sel : ('a, Types.dependency_graph_manifest) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (dependency_graph_manifests ?after ?first ?with_dependencies
           ?dependencies_first ?dependencies_after (Connection.page sel)))
    after

(** [deploy_keys] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let deploy_keys_paged ?after ?first (sel : ('a, Types.deploy_key) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> deploy_keys ?after ?first (Connection.page sel))
    after

(** [deployments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [environments]: Environments to list deployments for}
 {- [order_by]: Ordering options for deployments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let deployments_paged ?environments ?order_by ?after ?first
    (sel : ('a, Types.deployment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      deployments ?environments ?order_by ?after ?first (Connection.page sel))
    after

(** [discussion_categories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [filter_by_assignable]: Filter by categories that are assignable by the viewer.}} *)
let discussion_categories_paged ?after ?first ?filter_by_assignable
    (sel : ('a, Types.discussion_category) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      discussion_categories ?after ?first ?filter_by_assignable
        (Connection.page sel))
    after

(** [discussions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [category_id]: Only include discussions that belong to the category with this ID.}
 {- [states]: A list of states to filter the discussions by.}
 {- [order_by]: Ordering options for discussions returned from the connection.}
 {- [answered]: Only show answered or unanswered discussions}} *)
let discussions_paged ?after ?first ?category_id ?states ?order_by ?answered
    (sel : ('a, Types.discussion) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      discussions ?after ?first ?category_id ?states ?order_by ?answered
        (Connection.page sel))
    after

(** [environments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the environments}
 {- [pinned_environment_filter]: Filter to control pinned environments return}
 {- [names]: The names of the environments to be returned.}} *)
let environments_paged ?after ?first ?order_by ?pinned_environment_filter ?names
    (sel : ('a, Types.environment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      environments ?after ?first ?order_by ?pinned_environment_filter ?names
        (Connection.page sel))
    after

(** [forks] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Array of viewer's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the current viewer owns.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let forks_paged ?privacy ?visibility ?order_by ?affiliations ?owner_affiliations
    ?is_locked ?has_issues_enabled ?after ?first
    (sel : ('a, Types.repository) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      forks ?privacy ?visibility ?order_by ?affiliations ?owner_affiliations
        ?is_locked ?has_issues_enabled ?after ?first (Connection.page sel))
    after

(** [issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issue fields returned from the connection.}} *)
let issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (issue_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [issue_types] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for issue types returned from the connection.}} *)
let issue_types_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_type) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (issue_types ?after ?first ?order_by (Connection.page sel)))
    after

(** [issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for issues returned from the connection.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [states]: A list of states to filter the issues by.}
 {- [filter_by]: Filtering options for issues returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let issues_paged ?order_by ?labels ?states ?filter_by ?after ?first
    (sel : ('a, Types.issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      issues ?order_by ?labels ?states ?filter_by ?after ?first
        (Connection.page sel))
    after

(** [labels] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: If provided, searches labels by name and description.}} *)
let labels_paged ?order_by ?after ?first ?query
    (sel : ('a, Types.label) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (labels ?order_by ?after ?first ?query (Connection.page sel)))
    after

(** [languages] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let languages_paged ?after ?first ?order_by
    (sel : ('a, Types.language) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (languages ?after ?first ?order_by (Connection.page sel)))
    after

(** [mentionable_users] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: Filters users with query on user name and login}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let mentionable_users_paged ?query ?after ?first
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> mentionable_users ?query ?after ?first (Connection.page sel))
    after

(** [milestones] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [states]: Filter by the state of the milestones.}
 {- [order_by]: Ordering options for milestones.}
 {- [query]: Filters milestones with a query on the title}} *)
let milestones_paged ?after ?first ?states ?order_by ?query
    (sel : ('a, Types.milestone) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (milestones ?after ?first ?states ?order_by ?query (Connection.page sel)))
    after

(** [packages] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [names]: Find packages by their names.}
 {- [repository_id]: Find packages in a repository by ID.}
 {- [package_type]: Filter registry package by type.}
 {- [order_by]: Ordering of the returned packages.}} *)
let packages_paged ?after ?first ?names ?repository_id ?package_type ?order_by
    (sel : ('a, Types.package) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      packages ?after ?first ?names ?repository_id ?package_type ?order_by
        (Connection.page sel))
    after

(** [pinned_discussions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pinned_discussions_paged ?after ?first
    (sel : ('a, Types.pinned_discussion) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> pinned_discussions ?after ?first (Connection.page sel))
    after

(** [pinned_environments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for the environments}} *)
let pinned_environments_paged ?after ?first ?order_by
    (sel : ('a, Types.pinned_environment) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (pinned_environments ?after ?first ?order_by (Connection.page sel)))
    after

(** [pinned_issue_fields] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: The order in which to return pinned issue fields.}} *)
let pinned_issue_fields_paged ?after ?first ?order_by
    (sel : ('a, Types.issue_fields) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (pinned_issue_fields ?after ?first ?order_by (Connection.page sel)))
    after

(** [pinned_issues] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pinned_issues_paged ?after ?first
    (sel : ('a, Types.pinned_issue) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty (pinned_issues ?after ?first (Connection.page sel)))
    after

(** [planning_statuses] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let planning_statuses_paged ?after ?first
    (sel : ('a, Types.planning_status) Selection.t) : ('a Page.t, t) Selection.t
    =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (planning_statuses ?after ?first (Connection.page sel)))
    after

(** [projects_v2] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [query]: A project to search for linked to the repo.}
 {- [order_by]: How to order the returned projects.}
 {- [min_permission_level]: Filter projects based on user role.}} *)
let projects_v2_paged ?after ?first ?query ?order_by ?min_permission_level
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      projects_v2 ?after ?first ?query ?order_by ?min_permission_level
        (Connection.page sel))
    after

(** [pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [states]: A list of states to filter the pull requests by.}
 {- [labels]: A list of label names to filter the pull requests by.}
 {- [head_ref_name]: The head ref name to filter the pull requests by.}
 {- [base_ref_name]: The base ref name to filter the pull requests by.}
 {- [order_by]: Ordering options for pull requests returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let pull_requests_paged ?states ?labels ?head_ref_name ?base_ref_name ?order_by
    ?after ?first (sel : ('a, Types.pull_request) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      pull_requests ?states ?labels ?head_ref_name ?base_ref_name ?order_by
        ?after ?first (Connection.page sel))
    after

(** [recent_projects] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let recent_projects_paged ?after ?first
    (sel : ('a, Types.project_v2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> recent_projects ?after ?first (Connection.page sel))
    after

(** [refs] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: Filters refs with query on name}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [ref_prefix]: A ref name prefix like [refs/heads/], [refs/tags/], etc.}
 {- [direction]: DEPRECATED: use orderBy. The ordering direction.}
 {- [order_by]: Ordering options for refs returned from the connection.}} *)
let refs_paged ?query ?after ?first ~ref_prefix ?direction ?order_by
    (sel : ('a, Types.ref_2) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (refs ?query ?after ?first ~ref_prefix ?direction ?order_by
           (Connection.page sel)))
    after

(** [releases] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let releases_paged ?after ?first ?order_by
    (sel : ('a, Types.release) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> releases ?after ?first ?order_by (Connection.page sel))
    after

(** [repository_custom_property_values] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let repository_custom_property_values_paged ?after ?first
    (sel : ('a, Types.repository_custom_property_value) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (repository_custom_property_values ?after ?first (Connection.page sel)))
    after

(** [repository_topics] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let repository_topics_paged ?after ?first
    (sel : ('a, Types.repository_topic) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> repository_topics ?after ?first (Connection.page sel))
    after

(** [rulesets] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [include_parents]: Return rulesets configured at higher levels that apply to this repository}
 {- [targets]: Return rulesets that apply to the specified target}} *)
let rulesets_paged ?after ?first ?include_parents ?targets
    (sel : ('a, Types.repository_ruleset) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (rulesets ?after ?first ?include_parents ?targets (Connection.page sel)))
    after

(** [stargazers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let stargazers_paged ?after ?first ?order_by
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> stargazers ?after ?first ?order_by (Connection.page sel))
    after

(** [submodules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let submodules_paged ?after ?first (sel : ('a, Types.submodule) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> submodules ?after ?first (Connection.page sel))
    after

(** [suggested_actors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [query]: Search actors with query on user name and login.}
 {- [login_names]: A comma separated list of login names to filter actors by. Only the first 10 logins will be used.}
 {- [capabilities]: A list of capabilities to filter actors by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let suggested_actors_paged ?query ?login_names ~capabilities ?after ?first
    (sel : ('a, Types.actor) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      suggested_actors ?query ?login_names ~capabilities ?after ?first
        (Connection.page sel))
    after

(** [vulnerability_alerts] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [states]: Filter by the state of the alert}
 {- [dependency_scopes]: Filter by the scope of the alert's dependency}
 {- [classifications]: Filter by the classification of the alert's associated security advisory}} *)
let vulnerability_alerts_paged ?after ?first ?states ?dependency_scopes
    ?classifications
    (sel : ('a, Types.repository_vulnerability_alert) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after ->
      Connection.or_empty
        (vulnerability_alerts ?after ?first ?states ?dependency_scopes
           ?classifications (Connection.page sel)))
    after

(** [watchers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Graphql_select.Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let watchers_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Repository"
    (fun after -> watchers ?after ?first (Connection.page sel))
    after
