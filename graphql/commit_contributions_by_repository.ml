(** The object type [CommitContributionsByRepository].

This aggregates commits made by a user within one repository. *)

open Graphql_select

type t = Types.commit_contributions_by_repository

(** The commit contributions, each representing a day.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for commit contributions returned from the connection.}} *)
let contributions ?after ?before ?first ?last ?order_by
    (sel : ('a, Types.created_commit_contribution_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "contributions" "CreatedCommitContributionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "CommitContributionOrder" Input.jsont
          (order_by : Types.commit_contribution_order option);
      ]
    sel

(** The repository in which the commits were made. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The HTTP path for the user's commits to the repository in this time range. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for the user's commits to the repository in this time range. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
