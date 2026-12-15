(** The input object [CheckRunFilter].

The filters that are available when fetching check runs. *)

open Graphql_select

type t = Types.check_run_filter

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_check_type]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [check_type]: Filters the check runs by this type.}
 {- [app_id]: Filters the check runs created by this application ID.}
 {- [check_name]: Filters the check runs by this name.}
 {- [status]: Filters the check runs by this status. Superceded by statuses.}
 {- [statuses]: Filters the check runs by this status. Overrides status.}
 {- [conclusions]: Filters the check runs by these conclusions.}} *)
let make ?check_type ?app_id ?check_name ?status ?statuses ?conclusions () : t =
  Input.make
    [
      Input.opt "checkType" Check_run_type.jsont check_type;
      Input.opt "appId" Scalar.int app_id;
      Input.opt "checkName" Jsont.string check_name;
      Input.opt "status" Check_status_state.jsont status;
      Input.opt "statuses" (Jsont.list Check_status_state.jsont) statuses;
      Input.opt "conclusions"
        (Jsont.list Check_conclusion_state.jsont)
        conclusions;
    ]

(** [clear_check_type t] is [t] with the field [checkType] set to [null], whatever [make] gave it. This is not the same as leaving [~check_type] out of [make]: see {!make}. *)
let clear_check_type (t : t) : t = Input.clear "checkType" t

(** [clear_app_id t] is [t] with the field [appId] set to [null], whatever [make] gave it. This is not the same as leaving [~app_id] out of [make]: see {!make}. *)
let clear_app_id (t : t) : t = Input.clear "appId" t

(** [clear_check_name t] is [t] with the field [checkName] set to [null], whatever [make] gave it. This is not the same as leaving [~check_name] out of [make]: see {!make}. *)
let clear_check_name (t : t) : t = Input.clear "checkName" t

(** [clear_status t] is [t] with the field [status] set to [null], whatever [make] gave it. This is not the same as leaving [~status] out of [make]: see {!make}. *)
let clear_status (t : t) : t = Input.clear "status" t

(** [clear_statuses t] is [t] with the field [statuses] set to [null], whatever [make] gave it. This is not the same as leaving [~statuses] out of [make]: see {!make}. *)
let clear_statuses (t : t) : t = Input.clear "statuses" t

(** [clear_conclusions t] is [t] with the field [conclusions] set to [null], whatever [make] gave it. This is not the same as leaving [~conclusions] out of [make]: see {!make}. *)
let clear_conclusions (t : t) : t = Input.clear "conclusions" t
