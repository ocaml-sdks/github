(** The object type [OrganizationsHovercardContext].

An organization list hovercard context *)

open Graphql_select

type t = Types.organizations_hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string

(** Organizations this user is a member of that are relevant

{ul
 {- [order_by]: Ordering options for the User's organizations.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let relevant_organizations ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.organization_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "relevantOrganizations" "OrganizationConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "OrganizationOrder" Input.jsont
          (order_by : Types.organization_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The total number of organizations this user is in *)
let total_organization_count : (int, t) Selection.t =
  Field.scalar "totalOrganizationCount" "Int"
    Field.(non_null named)
    Scalar.small_int
