(** The interface [HovercardContext].

An individual line of a hovercard *)

open Graphql_select

type t = Types.hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string

(** [on_generic_hovercard_context sel] is [sel] on the objects of type [GenericHovercardContext], and [None] on the others. *)
let on_generic_hovercard_context
    (sel : ('a, Types.generic_hovercard_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GenericHovercardContext" [ "GenericHovercardContext" ] sel

(** [on_organization_teams_hovercard_context sel] is [sel] on the objects of type [OrganizationTeamsHovercardContext], and [None] on the others. *)
let on_organization_teams_hovercard_context
    (sel : ('a, Types.organization_teams_hovercard_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationTeamsHovercardContext"
    [ "OrganizationTeamsHovercardContext" ]
    sel

(** [on_organizations_hovercard_context sel] is [sel] on the objects of type [OrganizationsHovercardContext], and [None] on the others. *)
let on_organizations_hovercard_context
    (sel : ('a, Types.organizations_hovercard_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "OrganizationsHovercardContext"
    [ "OrganizationsHovercardContext" ]
    sel

(** [on_review_status_hovercard_context sel] is [sel] on the objects of type [ReviewStatusHovercardContext], and [None] on the others. *)
let on_review_status_hovercard_context
    (sel : ('a, Types.review_status_hovercard_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ReviewStatusHovercardContext" [ "ReviewStatusHovercardContext" ] sel

(** [on_viewer_hovercard_context sel] is [sel] on the objects of type [ViewerHovercardContext], and [None] on the others. *)
let on_viewer_hovercard_context
    (sel : ('a, Types.viewer_hovercard_context) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "ViewerHovercardContext" [ "ViewerHovercardContext" ] sel
