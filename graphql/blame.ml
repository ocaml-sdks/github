(** The object type [Blame].

Represents a Git blame. *)

open Graphql_select

type t = Types.blame

(** The list of ranges from a Git blame. *)
let ranges (sel : ('a, Types.blame_range) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "ranges" "BlameRange" Field.(non_null (list (non_null named))) sel
