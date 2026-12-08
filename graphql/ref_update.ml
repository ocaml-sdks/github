(** The input object [RefUpdate].

A ref update *)

open Graphql_select

type t = Types.ref_update

(** [make ()] is the input object with the fields given.

{ul
 {- [name]: The fully qualified name of the ref to be update. For example [refs/heads/branch-name]}
 {- [after_oid]: The value this ref should be updated to.}
 {- [before_oid]: The value this ref needs to point to before the update.}
 {- [force]: Force a non fast-forward update.}} *)
let make ~name ~after_oid ?before_oid ?force () : t =
  Input.make
    [
      Input.field "name" Git_refname.jsont name;
      Input.field "afterOid" Git_object_id.jsont after_oid;
      Input.opt "beforeOid" Git_object_id.jsont before_oid;
      Input.opt "force" Jsont.bool force;
    ]

(** [clear_before_oid t] is [t] with [beforeOid] set to [null]. *)
let clear_before_oid (t : t) : t = Input.clear "beforeOid" t

(** [clear_force t] is [t] with [force] set to [null]. *)
let clear_force (t : t) : t = Input.clear "force" t
