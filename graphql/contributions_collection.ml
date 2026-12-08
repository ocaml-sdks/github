(** The object type [ContributionsCollection].

A collection of contributions made by a user, including opened issues, commits, and pull requests. Contributions in private and internal repositories are only included with the optional read:user scope. *)

open Graphql_select

type t = Types.contributions_collection

(** Commit contributions made by the user, grouped by repository.

{ul
 {- [max_repositories]: How many repositories should be included.}} *)
let commit_contributions_by_repository ?max_repositories
    (sel : ('a, Types.commit_contributions_by_repository) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "commitContributionsByRepository" "CommitContributionsByRepository"
    Field.(non_null (list (non_null named)))
    ~args:
      [ Field.opt "maxRepositories" "Int" Scalar.small_int max_repositories ]
    sel

(** A calendar of this user's contributions on GitHub. *)
let contribution_calendar (sel : ('a, Types.contribution_calendar) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "contributionCalendar" "ContributionCalendar"
    Field.(non_null named)
    sel

(** The years the user has been making contributions with the most recent year first. *)
let contribution_years : (int list, t) Selection.t =
  Field.scalar "contributionYears" "Int"
    Field.(non_null (list (non_null named)))
    Scalar.small_int

(** Determine if this collection's time span ends in the current month. *)
let does_end_in_current_month : (bool, t) Selection.t =
  Field.scalar "doesEndInCurrentMonth" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The date of the first restricted contribution the user made in this time period. Can only be non-null when the user has enabled private contribution counts. *)
let earliest_restricted_contribution_date : (Ptime.date option, t) Selection.t =
  Field.scalar "earliestRestrictedContributionDate" "Date" Field.named
    Scalar.date

(** The ending date and time of this collection. *)
let ended_at : (Ptime.t, t) Selection.t =
  Field.scalar "endedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The first issue the user opened on GitHub. This will be null if that issue was opened outside the collection's time range and ignoreTimeRange is false. If the issue is not visible but the user has opted to show private contributions, a RestrictedContribution will be returned. *)
let first_issue_contribution
    (sel : ('a, Types.created_issue_or_restricted_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "firstIssueContribution" "CreatedIssueOrRestrictedContribution"
    Field.named sel

(** The first pull request the user opened on GitHub. This will be null if that pull request was opened outside the collection's time range and ignoreTimeRange is not true. If the pull request is not visible but the user has opted to show private contributions, a RestrictedContribution will be returned. *)
let first_pull_request_contribution
    (sel :
      ('a, Types.created_pull_request_or_restricted_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "firstPullRequestContribution"
    "CreatedPullRequestOrRestrictedContribution" Field.named sel

(** The first repository the user created on GitHub. This will be null if that first repository was created outside the collection's time range and ignoreTimeRange is false. If the repository is not visible, then a RestrictedContribution is returned. *)
let first_repository_contribution
    (sel :
      ('a, Types.created_repository_or_restricted_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "firstRepositoryContribution"
    "CreatedRepositoryOrRestrictedContribution" Field.named sel

(** Does the user have any more activity in the timeline that occurred prior to the collection's time range? *)
let has_activity_in_the_past : (bool, t) Selection.t =
  Field.scalar "hasActivityInThePast" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Determine if there are any contributions in this collection. *)
let has_any_contributions : (bool, t) Selection.t =
  Field.scalar "hasAnyContributions" "Boolean" Field.(non_null named) Jsont.bool

(** Determine if the user made any contributions in this time frame whose details are not visible because they were made in a private repository. Can only be true if the user enabled private contribution counts. *)
let has_any_restricted_contributions : (bool, t) Selection.t =
  Field.scalar "hasAnyRestrictedContributions" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Whether or not the collector's time span is all within the same day. *)
let is_single_day : (bool, t) Selection.t =
  Field.scalar "isSingleDay" "Boolean" Field.(non_null named) Jsont.bool

(** A list of issues the user opened.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [exclude_first]: Should the user's first issue ever be excluded from the result.}
 {- [exclude_popular]: Should the user's most commented issue be excluded from the result.}
 {- [order_by]: Ordering options for contributions returned from the connection.}} *)
let issue_contributions ?after ?before ?first ?last ?exclude_first
    ?exclude_popular ?order_by
    (sel : ('a, Types.created_issue_contribution_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "issueContributions" "CreatedIssueContributionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
        Field.opt "orderBy" "ContributionOrder" Input.jsont
          (order_by : Types.contribution_order option);
      ]
    sel

(** Issue contributions made by the user, grouped by repository.

{ul
 {- [max_repositories]: How many repositories should be included.}
 {- [exclude_first]: Should the user's first issue ever be excluded from the result.}
 {- [exclude_popular]: Should the user's most commented issue be excluded from the result.}} *)
let issue_contributions_by_repository ?max_repositories ?exclude_first
    ?exclude_popular
    (sel : ('a, Types.issue_contributions_by_repository) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "issueContributionsByRepository" "IssueContributionsByRepository"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "maxRepositories" "Int" Scalar.small_int max_repositories;
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    sel

(** When the user signed up for GitHub. This will be null if that sign up date falls outside the collection's time range and ignoreTimeRange is false. *)
let joined_git_hub_contribution
    (sel : ('a, Types.joined_git_hub_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "joinedGitHubContribution" "JoinedGitHubContribution" Field.named
    sel

(** The date of the most recent restricted contribution the user made in this time period. Can only be non-null when the user has enabled private contribution counts. *)
let latest_restricted_contribution_date : (Ptime.date option, t) Selection.t =
  Field.scalar "latestRestrictedContributionDate" "Date" Field.named Scalar.date

(** When this collection's time range does not include any activity from the user, use this to get a different collection from an earlier time range that does have activity. *)
let most_recent_collection_with_activity
    (sel : ('a, Types.contributions_collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mostRecentCollectionWithActivity" "ContributionsCollection"
    Field.named sel

(** Returns a different contributions collection from an earlier time range than this one that does not have any contributions. *)
let most_recent_collection_without_activity
    (sel : ('a, Types.contributions_collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "mostRecentCollectionWithoutActivity" "ContributionsCollection"
    Field.named sel

(** The issue the user opened on GitHub that received the most comments in the specified time frame. *)
let popular_issue_contribution
    (sel : ('a, Types.created_issue_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "popularIssueContribution" "CreatedIssueContribution" Field.named
    sel

(** The pull request the user opened on GitHub that received the most comments in the specified time frame. *)
let popular_pull_request_contribution
    (sel : ('a, Types.created_pull_request_contribution) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "popularPullRequestContribution" "CreatedPullRequestContribution"
    Field.named sel

(** Pull request contributions made by the user.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [exclude_first]: Should the user's first pull request ever be excluded from the result.}
 {- [exclude_popular]: Should the user's most commented pull request be excluded from the result.}
 {- [order_by]: Ordering options for contributions returned from the connection.}} *)
let pull_request_contributions ?after ?before ?first ?last ?exclude_first
    ?exclude_popular ?order_by
    (sel : ('a, Types.created_pull_request_contribution_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "pullRequestContributions"
    "CreatedPullRequestContributionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
        Field.opt "orderBy" "ContributionOrder" Input.jsont
          (order_by : Types.contribution_order option);
      ]
    sel

(** Pull request contributions made by the user, grouped by repository.

{ul
 {- [max_repositories]: How many repositories should be included.}
 {- [exclude_first]: Should the user's first pull request ever be excluded from the result.}
 {- [exclude_popular]: Should the user's most commented pull request be excluded from the result.}} *)
let pull_request_contributions_by_repository ?max_repositories ?exclude_first
    ?exclude_popular
    (sel : ('a, Types.pull_request_contributions_by_repository) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "pullRequestContributionsByRepository"
    "PullRequestContributionsByRepository"
    Field.(non_null (list (non_null named)))
    ~args:
      [
        Field.opt "maxRepositories" "Int" Scalar.small_int max_repositories;
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    sel

(** Pull request review contributions made by the user. Returns the most recently submitted review for each PR reviewed by the user.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for contributions returned from the connection.}} *)
let pull_request_review_contributions ?after ?before ?first ?last ?order_by
    (sel :
      ( 'a,
        Types.created_pull_request_review_contribution_connection )
      Selection.t) : ('a, t) Selection.t =
  Field.obj "pullRequestReviewContributions"
    "CreatedPullRequestReviewContributionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "ContributionOrder" Input.jsont
          (order_by : Types.contribution_order option);
      ]
    sel

(** Pull request review contributions made by the user, grouped by repository.

{ul
 {- [max_repositories]: How many repositories should be included.}} *)
let pull_request_review_contributions_by_repository ?max_repositories
    (sel :
      ('a, Types.pull_request_review_contributions_by_repository) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "pullRequestReviewContributionsByRepository"
    "PullRequestReviewContributionsByRepository"
    Field.(non_null (list (non_null named)))
    ~args:
      [ Field.opt "maxRepositories" "Int" Scalar.small_int max_repositories ]
    sel

(** A list of repositories owned by the user that the user created in this time range.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [exclude_first]: Should the user's first repository ever be excluded from the result.}
 {- [order_by]: Ordering options for contributions returned from the connection.}} *)
let repository_contributions ?after ?before ?first ?last ?exclude_first
    ?order_by
    (sel : ('a, Types.created_repository_contribution_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryContributions" "CreatedRepositoryContributionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "orderBy" "ContributionOrder" Input.jsont
          (order_by : Types.contribution_order option);
      ]
    sel

(** A count of contributions made by the user that the viewer cannot access. Only non-zero when the user has chosen to share their private contribution counts. *)
let restricted_contributions_count : (int, t) Selection.t =
  Field.scalar "restrictedContributionsCount" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The beginning date and time of this collection. *)
let started_at : (Ptime.t, t) Selection.t =
  Field.scalar "startedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** How many commits were made by the user in this time span. *)
let total_commit_contributions : (int, t) Selection.t =
  Field.scalar "totalCommitContributions" "Int"
    Field.(non_null named)
    Scalar.small_int

(** How many issues the user opened.

{ul
 {- [exclude_first]: Should the user's first issue ever be excluded from this count.}
 {- [exclude_popular]: Should the user's most commented issue be excluded from this count.}} *)
let total_issue_contributions ?exclude_first ?exclude_popular () :
    (int, t) Selection.t =
  Field.scalar "totalIssueContributions" "Int"
    Field.(non_null named)
    ~args:
      [
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    Scalar.small_int

(** How many pull requests the user opened.

{ul
 {- [exclude_first]: Should the user's first pull request ever be excluded from this count.}
 {- [exclude_popular]: Should the user's most commented pull request be excluded from this count.}} *)
let total_pull_request_contributions ?exclude_first ?exclude_popular () :
    (int, t) Selection.t =
  Field.scalar "totalPullRequestContributions" "Int"
    Field.(non_null named)
    ~args:
      [
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    Scalar.small_int

(** How many pull request reviews the user left. *)
let total_pull_request_review_contributions : (int, t) Selection.t =
  Field.scalar "totalPullRequestReviewContributions" "Int"
    Field.(non_null named)
    Scalar.small_int

(** How many different repositories the user committed to. *)
let total_repositories_with_contributed_commits : (int, t) Selection.t =
  Field.scalar "totalRepositoriesWithContributedCommits" "Int"
    Field.(non_null named)
    Scalar.small_int

(** How many different repositories the user opened issues in.

{ul
 {- [exclude_first]: Should the user's first issue ever be excluded from this count.}
 {- [exclude_popular]: Should the user's most commented issue be excluded from this count.}} *)
let total_repositories_with_contributed_issues ?exclude_first ?exclude_popular
    () : (int, t) Selection.t =
  Field.scalar "totalRepositoriesWithContributedIssues" "Int"
    Field.(non_null named)
    ~args:
      [
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    Scalar.small_int

(** How many different repositories the user left pull request reviews in. *)
let total_repositories_with_contributed_pull_request_reviews :
    (int, t) Selection.t =
  Field.scalar "totalRepositoriesWithContributedPullRequestReviews" "Int"
    Field.(non_null named)
    Scalar.small_int

(** How many different repositories the user opened pull requests in.

{ul
 {- [exclude_first]: Should the user's first pull request ever be excluded from this count.}
 {- [exclude_popular]: Should the user's most commented pull request be excluded from this count.}} *)
let total_repositories_with_contributed_pull_requests ?exclude_first
    ?exclude_popular () : (int, t) Selection.t =
  Field.scalar "totalRepositoriesWithContributedPullRequests" "Int"
    Field.(non_null named)
    ~args:
      [
        Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first;
        Field.opt "excludePopular" "Boolean" Jsont.bool exclude_popular;
      ]
    Scalar.small_int

(** How many repositories the user created.

{ul
 {- [exclude_first]: Should the user's first repository ever be excluded from this count.}} *)
let total_repository_contributions ?exclude_first () : (int, t) Selection.t =
  Field.scalar "totalRepositoryContributions" "Int"
    Field.(non_null named)
    ~args:[ Field.opt "excludeFirst" "Boolean" Jsont.bool exclude_first ]
    Scalar.small_int

(** The user who made the contributions in this collection. *)
let user (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "user" "User" Field.(non_null named) sel
