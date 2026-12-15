(** The input object [BulkSponsorship].

Information about a sponsorship to make for a user or organization with a GitHub Sponsors profile, as part of sponsoring many users or organizations at once. *)

open Graphql_select

type t = Types.bulk_sponsorship

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~amount () |> clear_sponsorable_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [sponsorable_id]: The ID of the user or organization who is receiving the sponsorship. Required if sponsorableLogin is not given.}
 {- [sponsorable_login]: The username of the user or organization who is receiving the sponsorship. Required if sponsorableId is not given.}
 {- [amount]: The amount to pay to the sponsorable in US dollars. Valid values: 1-12000.}} *)
let make ?sponsorable_id ?sponsorable_login ~amount () : t =
  Input.make
    [
      Input.opt "sponsorableId" Id.jsont sponsorable_id;
      Input.opt "sponsorableLogin" Jsont.string sponsorable_login;
      Input.field "amount" Scalar.small_int amount;
    ]

(** [clear_sponsorable_id t] is [t] with the field [sponsorableId] set to [null], whatever [make] gave it. This is not the same as leaving [~sponsorable_id] out of [make]: see {!make}. *)
let clear_sponsorable_id (t : t) : t = Input.clear "sponsorableId" t

(** [clear_sponsorable_login t] is [t] with the field [sponsorableLogin] set to [null], whatever [make] gave it. This is not the same as leaving [~sponsorable_login] out of [make]: see {!make}. *)
let clear_sponsorable_login (t : t) : t = Input.clear "sponsorableLogin" t
