(** The input object [CheckSuiteFilter].

The filters that are available when fetching check suites. *)

open Graphql_select

type t = Types.check_suite_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [app_id]: Filters the check suites created by this application ID.}
 {- [check_name]: Filters the check suites by this name.}} *)
let make ?app_id ?check_name () : t =
  Input.make
    [
      Input.opt "appId" Scalar.int app_id;
      Input.opt "checkName" Jsont.string check_name;
    ]

(** [clear_app_id t] is [t] with [appId] set to [null]. *)
let clear_app_id (t : t) : t = Input.clear "appId" t

(** [clear_check_name t] is [t] with [checkName] set to [null]. *)
let clear_check_name (t : t) : t = Input.clear "checkName" t
