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
