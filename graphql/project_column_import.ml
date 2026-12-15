(** The input object [ProjectColumnImport].

A project column and a list of its issues and PRs. *)

open Graphql_select

type t = Types.project_column_import

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~column_name ~position () |> clear_issues]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_issues t] is [t] with the field [issues] set to [null], whatever [make] gave it. This is not the same as leaving [~issues] out of [make]: see {!make}. *)
let clear_issues (t : t) : t = Input.clear "issues" t
