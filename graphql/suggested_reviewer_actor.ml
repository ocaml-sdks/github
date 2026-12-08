(** The object type [SuggestedReviewerActor].

A suggestion to review a pull request based on an actor's commit history, review comments, and integrations. *)

open Graphql_select

type t = Types.suggested_reviewer_actor

(** Is this suggestion based on past commits? *)
let is_author : (bool, t) Selection.t =
  Field.scalar "isAuthor" "Boolean" Field.(non_null named) Jsont.bool

(** Is this suggestion based on past review comments? *)
let is_commenter : (bool, t) Selection.t =
  Field.scalar "isCommenter" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the actor suggested to review the pull request. *)
let reviewer (sel : ('a, Types.actor) Selection.t) : ('a, t) Selection.t =
  Field.obj "reviewer" "Actor" Field.(non_null named) sel
