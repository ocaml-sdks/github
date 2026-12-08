(** The input object [ProjectColumnImport].

A project column and a list of its issues and PRs. *)

open Graphql_select

type t = Types.project_column_import

(** [make ()] is the input object with the fields given.

{ul
 {- [column_name]: The name of the column.}
 {- [position]: The position of the column, starting from 0.}
 {- [issues]: A list of issues and pull requests in the column.}} *)
let make ~column_name ~position ?issues () : t =
  Input.make
    [
      Input.field "columnName" Jsont.string column_name;
      Input.field "position" Scalar.small_int position;
      Input.opt "issues" (Jsont.list Input.jsont)
        (issues : Types.project_card_import list option);
    ]

(** [clear_issues t] is [t] with [issues] set to [null]. *)
let clear_issues (t : t) : t = Input.clear "issues" t
