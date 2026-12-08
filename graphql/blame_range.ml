(** The object type [BlameRange].

Represents a range of information from a Git blame. *)

open Graphql_select

type t = Types.blame_range

(** Identifies the recency of the change, from 1 (new) to 10 (old). This is calculated as a 2-quantile and determines the length of distance between the median age of all the changes in the file and the recency of the current range's change. *)
let age : (int, t) Selection.t =
  Field.scalar "age" "Int" Field.(non_null named) Scalar.small_int

(** Identifies the line author *)
let commit (sel : ('a, Types.commit) Selection.t) : ('a, t) Selection.t =
  Field.obj "commit" "Commit" Field.(non_null named) sel

(** The ending line for the range *)
let ending_line : (int, t) Selection.t =
  Field.scalar "endingLine" "Int" Field.(non_null named) Scalar.small_int

(** The starting line for the range *)
let starting_line : (int, t) Selection.t =
  Field.scalar "startingLine" "Int" Field.(non_null named) Scalar.small_int
