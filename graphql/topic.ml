(** The object type [Topic].

A topic aggregates entities that are related to a subject. *)

open Graphql_select

type t = Types.topic

(** The Node ID of the Topic object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The topic's name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A list of related topics, including aliases of this topic, sorted with the most relevant first. Returns up to 10 Topics.

{ul
 {- [first]: How many topics to return.}} *)
let related_topics ?first (sel : ('a, Types.topic) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "relatedTopics" "Topic"
    Field.(non_null (list (non_null named)))
    ~args:[ Field.opt "first" "Int" Scalar.small_int first ]
    sel

(** A list of repositories.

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
 {- [sponsorable_only]: If true, only repositories whose owner can be sponsored via GitHub Sponsors will be returned.}} *)
let repositories ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?before ?first
    ?last ?sponsorable_only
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
        Field.opt "sponsorableOnly" "Boolean" Jsont.bool sponsorable_only;
      ]
    sel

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

(** Returns a boolean indicating whether the viewing user has starred this starrable. *)
let viewer_has_starred : (bool, t) Selection.t =
  Field.scalar "viewerHasStarred" "Boolean" Field.(non_null named) Jsont.bool

(** [repositories] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [privacy]: If non-null, filters repositories according to privacy. Internal repositories are considered private; consider using the visibility argument if only internal repositories are needed. Cannot be combined with the visibility argument.}
 {- [visibility]: If non-null, filters repositories according to visibility. Cannot be combined with the privacy argument.}
 {- [order_by]: Ordering options for repositories returned from the connection}
 {- [affiliations]: Array of viewer's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the current viewer owns.}
 {- [owner_affiliations]: Array of owner's affiliation options for repositories returned from the connection. For example, OWNER will include only repositories that the organization or user being viewed owns.}
 {- [is_locked]: If non-null, filters repositories according to whether they have been locked}
 {- [has_issues_enabled]: If non-null, filters repositories according to whether they have issues enabled}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [sponsorable_only]: If true, only repositories whose owner can be sponsored via GitHub Sponsors will be returned.}} *)
let repositories_paged ?privacy ?visibility ?order_by ?affiliations
    ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
    ?sponsorable_only (sel : ('a, Types.repository) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Topic"
    (fun after ->
      repositories ?privacy ?visibility ?order_by ?affiliations
        ?owner_affiliations ?is_locked ?has_issues_enabled ?after ?first
        ?sponsorable_only (Connection.page sel))
    after

(** [stargazers] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [order_by]: Order for connection}} *)
let stargazers_paged ?after ?first ?order_by
    (sel : ('a, Types.user) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Topic"
    (fun after -> stargazers ?after ?first ?order_by (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Topic] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Topic" sel ids
