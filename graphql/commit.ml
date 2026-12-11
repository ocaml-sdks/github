(** The object type [Commit].

Represents a Git commit. *)

open Graphql_select

type t = Types.commit

(** An abbreviated version of the Git object ID *)
let abbreviated_oid : (string, t) Selection.t =
  Field.scalar "abbreviatedOid" "String" Field.(non_null named) Jsont.string

(** The number of additions in this commit. *)
let additions : (int, t) Selection.t =
  Field.scalar "additions" "Int" Field.(non_null named) Scalar.small_int

(** The merged Pull Request that introduced the commit to the repository. If the commit is not present in the default branch, additionally returns open Pull Requests associated with the commit

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for pull requests.}} *)
let associated_pull_requests ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.pull_request_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "associatedPullRequests" "PullRequestConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "PullRequestOrder" Input.jsont
          (order_by : Types.pull_request_order option);
      ]
    sel

(** Authorship details of the commit. *)
let author (sel : ('a, Types.git_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "author" "GitActor" Field.named sel

(** Check if the committer and the author match. *)
let authored_by_committer : (bool, t) Selection.t =
  Field.scalar "authoredByCommitter" "Boolean" Field.(non_null named) Jsont.bool

(** The datetime when this commit was authored. *)
let authored_date : (Ptime.t, t) Selection.t =
  Field.scalar "authoredDate" "DateTime" Field.(non_null named) Scalar.date_time

(** The list of authors for this commit based on the git author and the Co-authored-by message trailer. The git author will always be first.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let authors ?after ?before ?first ?last
    (sel : ('a, Types.git_actor_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "authors" "GitActorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Fetches [git blame] information.

{ul
 {- [path]: The file whose Git blame information you want.}} *)
let blame ~path (sel : ('a, Types.blame) Selection.t) : ('a, t) Selection.t =
  Field.obj "blame" "Blame"
    Field.(non_null named)
    ~args:[ Field.arg "path" "String!" Jsont.string path ]
    sel

include (
  struct
    let changed_files : (int, t) Selection.t =
      Field.scalar "changedFiles" "Int" Field.(non_null named) Scalar.small_int
  end :
    sig
      val changed_files : (int, t) Selection.t
      [@@ocaml.deprecated
        "`changedFiles` will be removed. Use `changedFilesIfAvailable` \
         instead. Removal on 2023-01-01 UTC."]
      (** We recommend using the [changedFilesIfAvailable] field instead of [changedFiles], as [changedFiles] will cause your request to return an error if GitHub is unable to calculate the number of changed files. *)
    end)

(** The number of changed files in this commit. If GitHub is unable to calculate the number of changed files (for example due to a timeout), this will return [null]. We recommend using this field instead of [changedFiles]. *)
let changed_files_if_available : (int option, t) Selection.t =
  Field.scalar "changedFilesIfAvailable" "Int" Field.named Scalar.small_int

(** The check suites associated with a commit.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [filter_by]: Filters the check suites by this type.}} *)
let check_suites ?after ?before ?first ?last ?filter_by
    (sel : ('a, Types.check_suite_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "checkSuites" "CheckSuiteConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "filterBy" "CheckSuiteFilter" Input.jsont
          (filter_by : Types.check_suite_filter option);
      ]
    sel

(** Comments made on the commit.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let comments ?after ?before ?first ?last
    (sel : ('a, Types.commit_comment_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "comments" "CommitCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The HTTP path for this Git object *)
let commit_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "commitResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this Git object *)
let commit_url : (Types.uri, t) Selection.t =
  Field.scalar "commitUrl" "URI" Field.(non_null named) Uri.jsont

(** The datetime when this commit was committed. *)
let committed_date : (Ptime.t, t) Selection.t =
  Field.scalar "committedDate" "DateTime"
    Field.(non_null named)
    Scalar.date_time

(** Check if committed via GitHub web UI. *)
let committed_via_web : (bool, t) Selection.t =
  Field.scalar "committedViaWeb" "Boolean" Field.(non_null named) Jsont.bool

(** Committer details of the commit. *)
let committer (sel : ('a, Types.git_actor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "committer" "GitActor" Field.named sel

(** The number of deletions in this commit. *)
let deletions : (int, t) Selection.t =
  Field.scalar "deletions" "Int" Field.(non_null named) Scalar.small_int

(** The deployments associated with a commit.

{ul
 {- [environments]: Environments to list deployments for}
 {- [order_by]: Ordering options for deployments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let deployments ?environments ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.deployment_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "deployments" "DeploymentConnection" Field.named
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

(** The tree entry representing the file located at the given path.

{ul
 {- [path]: The path for the file}} *)
let file ~path (sel : ('a, Types.tree_entry) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "file" "TreeEntry" Field.named
    ~args:[ Field.arg "path" "String!" Jsont.string path ]
    sel

(** The linear commit history starting from (and including) this commit, in the same order as [git log].

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [path]: If non-null, filters history to only show commits touching files under this path.}
 {- [author]: If non-null, filters history to only show commits with matching authorship.}
 {- [since]: Allows specifying a beginning time or date for fetching commits. Unexpected results may be returned for dates not between 1970-01-01 and 2099-12-13 (inclusive).}
 {- [until]: Allows specifying an ending time or date for fetching commits. Unexpected results may be returned for dates not between 1970-01-01 and 2099-12-13 (inclusive).}} *)
let history ?after ?before ?first ?last ?path ?author ?since ?until
    (sel : ('a, Types.commit_history_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "history" "CommitHistoryConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "path" "String" Jsont.string path;
        Field.opt "author" "CommitAuthor" Input.jsont
          (author : Types.commit_author option);
        Field.opt "since" "GitTimestamp" Scalar.date_time since;
        Field.opt "until" "GitTimestamp" Scalar.date_time until;
      ]
    sel

(** The Node ID of the Commit object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The Git commit message *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** The Git commit message body *)
let message_body : (string, t) Selection.t =
  Field.scalar "messageBody" "String" Field.(non_null named) Jsont.string

(** The commit message body rendered to HTML. *)
let message_body_html : (Types.html, t) Selection.t =
  Field.scalar "messageBodyHTML" "HTML" Field.(non_null named) Html.jsont

(** The Git commit message headline *)
let message_headline : (string, t) Selection.t =
  Field.scalar "messageHeadline" "String" Field.(non_null named) Jsont.string

(** The commit message headline rendered to HTML. *)
let message_headline_html : (Types.html, t) Selection.t =
  Field.scalar "messageHeadlineHTML" "HTML" Field.(non_null named) Html.jsont

(** The Git object ID *)
let oid : (Types.git_object_id, t) Selection.t =
  Field.scalar "oid" "GitObjectID" Field.(non_null named) Git_object_id.jsont

(** The organization this commit was made on behalf of. *)
let on_behalf_of (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "onBehalfOf" "Organization" Field.named sel

(** The parents of a commit.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let parents ?after ?before ?first ?last
    (sel : ('a, Types.commit_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "parents" "CommitConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

include (
  struct
    let pushed_date : (Ptime.t option, t) Selection.t =
      Field.scalar "pushedDate" "DateTime" Field.named Scalar.date_time
  end :
    sig
      val pushed_date : (Ptime.t option, t) Selection.t
      [@@ocaml.deprecated
        "`pushedDate` is no longer supported. Removal on 2023-07-01 UTC."]
      (** The datetime when this commit was pushed. *)
    end)

(** The Repository this commit belongs to *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this commit *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Commit signing information, if present. *)
let signature (sel : ('a, Types.git_signature) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "signature" "GitSignature" Field.named sel

(** Status information for this commit *)
let status (sel : ('a, Types.status) Selection.t) : ('a option, t) Selection.t =
  Field.obj "status" "Status" Field.named sel

(** Check and Status rollup information for this commit. *)
let status_check_rollup (sel : ('a, Types.status_check_rollup) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "statusCheckRollup" "StatusCheckRollup" Field.named sel

(** Returns a list of all submodules in this repository as of this Commit parsed from the .gitmodules file.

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

(** Returns a URL to download a tarball archive for a repository. Note: For private repositories, these links are temporary and expire after five minutes. *)
let tarball_url : (Types.uri, t) Selection.t =
  Field.scalar "tarballUrl" "URI" Field.(non_null named) Uri.jsont

(** Commit's root Tree *)
let tree (sel : ('a, Types.tree) Selection.t) : ('a, t) Selection.t =
  Field.obj "tree" "Tree" Field.(non_null named) sel

(** The HTTP path for the tree of this commit *)
let tree_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "treeResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the tree of this commit *)
let tree_url : (Types.uri, t) Selection.t =
  Field.scalar "treeUrl" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this commit *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Check if the viewer is able to change their subscription status for the repository. *)
let viewer_can_subscribe : (bool, t) Selection.t =
  Field.scalar "viewerCanSubscribe" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies if the viewer is watching, not watching, or ignoring the subscribable entity. *)
let viewer_subscription : (Types.subscription_state option, t) Selection.t =
  Field.scalar "viewerSubscription" "SubscriptionState" Field.named
    Subscription_state.jsont

(** Returns a URL to download a zipball archive for a repository. Note: For private repositories, these links are temporary and expire after five minutes. *)
let zipball_url : (Types.uri, t) Selection.t =
  Field.scalar "zipballUrl" "URI" Field.(non_null named) Uri.jsont

(** [associated_pull_requests] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Ordering options for pull requests.}} *)
let associated_pull_requests_paged ?after ?first ?order_by
    (sel : ('a, Types.pull_request) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after ->
      Connection.or_empty
        (associated_pull_requests ?after ?first ?order_by (Connection.page sel)))
    after

(** [authors] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let authors_paged ?after ?first (sel : ('a, Types.git_actor) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after -> authors ?after ?first (Connection.page sel))
    after

(** [check_suites] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [filter_by]: Filters the check suites by this type.}} *)
let check_suites_paged ?after ?first ?filter_by
    (sel : ('a, Types.check_suite) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after ->
      Connection.or_empty
        (check_suites ?after ?first ?filter_by (Connection.page sel)))
    after

(** [comments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let comments_paged ?after ?first (sel : ('a, Types.commit_comment) Selection.t)
    : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after -> comments ?after ?first (Connection.page sel))
    after

(** [deployments] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [environments]: Environments to list deployments for}
 {- [order_by]: Ordering options for deployments returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let deployments_paged ?environments ?order_by ?after ?first
    (sel : ('a, Types.deployment) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after ->
      Connection.or_empty
        (deployments ?environments ?order_by ?after ?first (Connection.page sel)))
    after

(** [history] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [path]: If non-null, filters history to only show commits touching files under this path.}
 {- [author]: If non-null, filters history to only show commits with matching authorship.}
 {- [since]: Allows specifying a beginning time or date for fetching commits. Unexpected results may be returned for dates not between 1970-01-01 and 2099-12-13 (inclusive).}
 {- [until]: Allows specifying an ending time or date for fetching commits. Unexpected results may be returned for dates not between 1970-01-01 and 2099-12-13 (inclusive).}} *)
let history_paged ?after ?first ?path ?author ?since ?until
    (sel : ('a, Types.commit) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after ->
      history ?after ?first ?path ?author ?since ?until (Connection.page sel))
    after

(** [parents] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let parents_paged ?after ?first (sel : ('a, Types.commit) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after -> parents ?after ?first (Connection.page sel))
    after

(** [submodules] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let submodules_paged ?after ?first (sel : ('a, Types.submodule) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Commit"
    (fun after -> submodules ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Commit] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Commit" sel ids
