(** The object type [GitActor].

Represents an actor in a Git commit (ie. an author or committer). *)

open Graphql_select

type t = Types.git_actor

(** A URL pointing to the author's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The timestamp of the Git action (authoring or committing). *)
let date : (Ptime.t option, t) Selection.t =
  Field.scalar "date" "GitTimestamp" Field.named Scalar.date_time

(** The email in the Git commit. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The name in the Git commit. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The GitHub user corresponding to the email field. Null if no such user exists. *)
let user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "user" "User" Field.named sel
