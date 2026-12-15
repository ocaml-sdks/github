(** The input object [CheckSuiteFilter].

The filters that are available when fetching check suites. *)

open Graphql_select

type t = Types.check_suite_filter

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_app_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [app_id]: Filters the check suites created by this application ID.}
 {- [check_name]: Filters the check suites by this name.}} *)
let make ?app_id ?check_name () : t =
  Input.make
    [
      Input.opt "appId" Scalar.int app_id;
      Input.opt "checkName" Jsont.string check_name;
    ]

(** [clear_app_id t] is [t] with the field [appId] set to [null], whatever [make] gave it. This is not the same as leaving [~app_id] out of [make]: see {!make}. *)
let clear_app_id (t : t) : t = Input.clear "appId" t

(** [clear_check_name t] is [t] with the field [checkName] set to [null], whatever [make] gave it. This is not the same as leaving [~check_name] out of [make]: see {!make}. *)
let clear_check_name (t : t) : t = Input.clear "checkName" t
