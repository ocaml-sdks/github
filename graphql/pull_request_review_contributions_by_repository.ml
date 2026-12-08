(** The object type [PullRequestReviewContributionsByRepository].

This aggregates pull request reviews made by a user within one repository. *)

open Graphql_select

type t = Types.pull_request_review_contributions_by_repository

(** The pull request review contributions.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for contributions returned from the connection.}} *)
let contributions ?after ?before ?first ?last ?order_by
    (sel :
      ( 'a,
        Types.created_pull_request_review_contribution_connection )
      Selection.t) : ('a, t) Selection.t =
  Field.obj "contributions" "CreatedPullRequestReviewContributionConnection"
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

(** The repository in which the pull request reviews were made. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel
