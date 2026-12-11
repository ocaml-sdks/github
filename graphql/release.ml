(** The object type [Release].

A release contains the content for a release. *)

open Graphql_select

type t = Types.release

(** The author of the release *)
let author (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "User" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The description of the release. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** The description of this release rendered to HTML. *)
let description_html : (Types.html option, t) Selection.t =
  Field.scalar "descriptionHTML" "HTML" Field.named Html.jsont

(** The Node ID of the Release object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not the release is immutable *)
let immutable : (bool, t) Selection.t =
  Field.scalar "immutable" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the release is a draft *)
let is_draft : (bool, t) Selection.t =
  Field.scalar "isDraft" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the release is the latest releast *)
let is_latest : (bool, t) Selection.t =
  Field.scalar "isLatest" "Boolean" Field.(non_null named) Jsont.bool

(** Whether or not the release is a prerelease *)
let is_prerelease : (bool, t) Selection.t =
  Field.scalar "isPrerelease" "Boolean" Field.(non_null named) Jsont.bool

(** A list of users mentioned in the release description

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let mentions ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "mentions" "UserConnection" Field.named
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The title of the release. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** Identifies the date and time when the release was created. *)
let published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.named Scalar.date_time

(** A list of reactions grouped by content left on the subject. *)
let reaction_groups (sel : ('a, Types.reaction_group) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "reactionGroups" "ReactionGroup" Field.(list (non_null named)) sel

(** A list of Reactions left on the Issue.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions ?after ?before ?first ?last ?content ?order_by
    (sel : ('a, Types.reaction_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactions" "ReactionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "content" "ReactionContent" Reaction_content.jsont content;
        Field.opt "orderBy" "ReactionOrder" Input.jsont
          (order_by : Types.reaction_order option);
      ]
    sel

(** List of releases assets which are dependent on this release.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [name]: A name to filter the assets by.}} *)
let release_assets ?after ?before ?first ?last ?name
    (sel : ('a, Types.release_asset_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "releaseAssets" "ReleaseAssetConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "name" "String" Jsont.string name;
      ]
    sel

(** The repository that the release belongs to. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for this issue *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** A description of the release, rendered to HTML without any links in it.

{ul
 {- [limit]: How many characters to return.}} *)
let short_description_html ?limit () : (Types.html option, t) Selection.t =
  Field.scalar "shortDescriptionHTML" "HTML" Field.named
    ~args:[ Field.opt "limit" "Int" Scalar.small_int limit ]
    Html.jsont

(** The Git tag the release points to *)
let tag (sel : ('a, Types.ref_2) Selection.t) : ('a option, t) Selection.t =
  Field.obj "tag" "Ref" Field.named sel

(** The tag commit for this release. *)
let tag_commit (sel : ('a, Types.commit) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "tagCommit" "Commit" Field.named sel

(** The name of the release's Git tag *)
let tag_name : (string, t) Selection.t =
  Field.scalar "tagName" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The HTTP URL for this issue *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** Can user react to this subject *)
let viewer_can_react : (bool, t) Selection.t =
  Field.scalar "viewerCanReact" "Boolean" Field.(non_null named) Jsont.bool

(** [mentions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let mentions_paged ?after ?first (sel : ('a, Types.user) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"Release"
    (fun after ->
      Connection.or_empty (mentions ?after ?first (Connection.page sel)))
    after

(** [reactions] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [content]: Allows filtering Reactions by emoji.}
 {- [order_by]: Allows specifying the order in which reactions are returned.}} *)
let reactions_paged ?after ?first ?content ?order_by
    (sel : ('a, Types.reaction) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Release"
    (fun after ->
      reactions ?after ?first ?content ?order_by (Connection.page sel))
    after

(** [release_assets] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [name]: A name to filter the assets by.}} *)
let release_assets_paged ?after ?first ?name
    (sel : ('a, Types.release_asset) Selection.t) : ('a Page.t, t) Selection.t =
  Page.field ~typename:"Release"
    (fun after -> release_assets ?after ?first ?name (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [Release] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Release" sel ids
