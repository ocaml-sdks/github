(** The input object [CommitMessage].

A message to include with a new commit *)

open Graphql_select

type t = Types.commit_message

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~headline () |> clear_body]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [headline]: The headline of the message.}
 {- [body]: The body of the message.}} *)
let make ~headline ?body () : t =
  Input.make
    [
      Input.field "headline" Jsont.string headline;
      Input.opt "body" Jsont.string body;
    ]

(** [clear_body t] is [t] with the field [body] set to [null], whatever [make] gave it. This is not the same as leaving [~body] out of [make]: see {!make}. *)
let clear_body (t : t) : t = Input.clear "body" t
