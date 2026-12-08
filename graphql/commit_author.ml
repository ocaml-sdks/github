(** The input object [CommitAuthor].

Specifies an author for filtering Git commits. *)

open Graphql_select

type t = Types.commit_author

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: ID of a User to filter by. If non-null, only commits authored by this user will be returned. This field takes precedence over emails.}
 {- [emails]: Email addresses to filter by. Commits authored by any of the specified email addresses will be returned.}} *)
let make ?id ?emails () : t =
  Input.make
    [
      Input.opt "id" Id.jsont id;
      Input.opt "emails" (Jsont.list Jsont.string) emails;
    ]

(** [clear_id t] is [t] with [id] set to [null]. *)
let clear_id (t : t) : t = Input.clear "id" t

(** [clear_emails t] is [t] with [emails] set to [null]. *)
let clear_emails (t : t) : t = Input.clear "emails" t
