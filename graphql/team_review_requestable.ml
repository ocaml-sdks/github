(** The interface [TeamReviewRequestable].

Represents a team that can be requested to review a pull request. *)

open Graphql_select

type t = Types.team_review_requestable

(** The Node ID of the TeamReviewRequestable object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The name of the team. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** A unique, human-readable identifier for the team. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** [on_enterprise_team sel] is [sel] on the objects of type [EnterpriseTeam], and [None] on the others. *)
let on_enterprise_team (sel : ('a, Types.enterprise_team) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseTeam" [ "EnterpriseTeam" ] sel

(** [on_team sel] is [sel] on the objects of type [Team], and [None] on the others. *)
let on_team (sel : ('a, Types.team) Selection.t) : ('a option, t) Selection.t =
  Field.on "Team" [ "Team" ] sel

(** [on_member_statusable sel] is [sel] on the objects that implement [MemberStatusable], and [None] on the others. *)
let on_member_statusable (sel : ('a, Types.member_statusable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "MemberStatusable" [ "Team" ] sel

(** [on_node sel] is [sel] on the objects that implement [Node], and [None] on the others. *)
let on_node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.on "Node" [ "EnterpriseTeam"; "Team" ] sel

(** [on_subscribable sel] is [sel] on the objects that implement [Subscribable], and [None] on the others. *)
let on_subscribable (sel : ('a, Types.subscribable) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Subscribable" [ "Team" ] sel
