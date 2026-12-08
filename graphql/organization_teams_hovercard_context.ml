(** The object type [OrganizationTeamsHovercardContext].

An organization teams hovercard context *)

open Graphql_select

type t = Types.organization_teams_hovercard_context

(** A string describing this context *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

(** An octicon to accompany this context *)
let octicon : (string, t) Selection.t =
  Field.scalar "octicon" "String" Field.(non_null named) Jsont.string

(** Teams in this organization the user is a member of that are relevant

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let relevant_teams ?after ?before ?first ?last
    (sel : ('a, Types.team_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "relevantTeams" "TeamConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The path for the full team list for this user *)
let teams_resource_path : (Types.uri, t) Selection.t =
  Field.scalar "teamsResourcePath" "URI" Field.(non_null named) Uri.jsont

(** The URL for the full team list for this user *)
let teams_url : (Types.uri, t) Selection.t =
  Field.scalar "teamsUrl" "URI" Field.(non_null named) Uri.jsont

(** The total number of teams the user is on in the organization *)
let total_team_count : (int, t) Selection.t =
  Field.scalar "totalTeamCount" "Int" Field.(non_null named) Scalar.small_int
