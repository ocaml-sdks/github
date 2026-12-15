(** The input object [CommitAuthor].

Specifies an author for filtering Git commits. *)

open Graphql_select

type t = Types.commit_author

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_id]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [id]: ID of a User to filter by. If non-null, only commits authored by this user will be returned. This field takes precedence over emails.}
 {- [emails]: Email addresses to filter by. Commits authored by any of the specified email addresses will be returned.}} *)
let make ?id ?emails () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "emails" (Jsont.list Jsont.string) emails;
    ]

(** [clear_id t] is [t] with the field [id] set to [null], whatever [make] gave it. This is not the same as leaving [~id] out of [make]: see {!make}. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_emails t] is [t] with the field [emails] set to [null], whatever [make] gave it. This is not the same as leaving [~emails] out of [make]: see {!make}. *)
let clear_emails (t : t) : t = Input.clear "emails" t
