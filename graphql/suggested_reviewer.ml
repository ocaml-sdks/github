(** The object type [SuggestedReviewer].

A suggestion to review a pull request based on a user's commit history and review comments. *)

open Graphql_select

type t = Types.suggested_reviewer

(** Is this suggestion based on past commits? *)
let is_author : (bool, t) Selection.t =
  Field.scalar "isAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** Is this suggestion based on past review comments? *)
let is_commenter : (bool, t) Selection.t =
  Field.scalar "isCommenter" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the user suggested to review the pull request. *)
let reviewer (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
  Field.obj "reviewer" "User" Field.(non_null named) sel
