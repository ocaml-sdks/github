(** The object type [SponsorsGoal].

A goal associated with a GitHub Sponsors listing, representing a target the sponsored maintainer would like to attain. *)

open Graphql_select

type t = Types.sponsors_goal

(** A description of the goal from the maintainer. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** What the objective of this goal is. *)
let kind : (Types.sponsors_goal_kind, t) Selection.t =
  Field.scalar "kind" "SponsorsGoalKind"
    Field.(non_null named)
    Sponsors_goal_kind.jsont

(** The percentage representing how complete this goal is, between 0-100. *)
let percent_complete : (int, t) Selection.t =
  Field.scalar "percentComplete" "Int" Field.(non_null named) Scalar.small_int

(** What the goal amount is. Represents an amount in USD for monthly sponsorship amount goals. Represents a count of unique sponsors for total sponsors count goals. *)
let target_value : (int, t) Selection.t =
  Field.scalar "targetValue" "Int" Field.(non_null named) Scalar.small_int

(** A brief summary of the kind and target value of this goal. *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string
