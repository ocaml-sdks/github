(** The input object [CommitMessage].

A message to include with a new commit *)

open Graphql_select

type t = Types.commit_message

(** [make ()] is the input object with the fields given.

{ul
 {- [headline]: The headline of the message.}
 {- [body]: The body of the message.}} *)
let make ~headline ?body () : t =
  Input.make
    [
      Input.field "headline" Jsont.string headline;
      Input.opt "body" Jsont.string body;
    ]

(** [clear_body t] is [t] with [body] set to [null]. *)
let clear_body (t : t) : t = Input.clear "body" t
