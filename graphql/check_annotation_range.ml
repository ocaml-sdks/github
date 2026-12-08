(** The input object [CheckAnnotationRange].

Information from a check run analysis to specific lines of code. *)

open Graphql_select

type t = Types.check_annotation_range

(** [make ()] is the input object with the fields given.

{ul
 {- [start_line]: The starting line of the range.}
 {- [start_column]: The starting column of the range.}
 {- [end_line]: The ending line of the range.}
 {- [end_column]: The ending column of the range.}} *)
let make ~start_line ?start_column ~end_line ?end_column () : t =
  Input.make
    [
      Input.field "startLine" Scalar.small_int start_line;
      Input.opt "startColumn" Scalar.small_int start_column;
      Input.field "endLine" Scalar.small_int end_line;
      Input.opt "endColumn" Scalar.small_int end_column;
    ]

(** [clear_start_column t] is [t] with [startColumn] set to [null]. *)
let clear_start_column (t : t) : t = Input.clear "startColumn" t

(** [clear_end_column t] is [t] with [endColumn] set to [null]. *)
let clear_end_column (t : t) : t = Input.clear "endColumn" t
