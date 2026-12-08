(** The object type [CommitAuthorEmailPatternParameters].

Parameters to be used for the commit_author_email_pattern rule *)

open Graphql_select

type t = Types.commit_author_email_pattern_parameters

(** How this rule appears when configuring it. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** If true, the rule will fail if the pattern matches. *)
let negate : (bool, t) Selection.t =
  Field.scalar "negate" "Boolean" Field.(non_null named) Jsont.bool

(** The operator to use for matching. *)
let operator : (string, t) Selection.t =
  Field.scalar "operator" "String" Field.(non_null named) Jsont.string

(** The pattern to match with. *)
let pattern : (string, t) Selection.t =
  Field.scalar "pattern" "String" Field.(non_null named) Jsont.string
