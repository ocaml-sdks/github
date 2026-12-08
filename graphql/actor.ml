(** The interface [Actor].

Represents an object which can take actions on GitHub. Typically a User or Bot. *)

open Graphql_select

type t = Types.actor

(** A URL pointing to the actor's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The username of the actor. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** The HTTP path for this actor. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** The HTTP URL for this actor. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [on_bot sel] is [sel] on the objects of type [Bot], and [None] on the others. *)
let on_bot (sel : ('a, Types.bot) Selection.t) : ('a option, t) Selection.t =
  Field.on "Bot" [ "Bot" ] sel

(** [on_enterprise_user_account sel] is [sel] on the objects of type [EnterpriseUserAccount], and [None] on the others. *)
let on_enterprise_user_account
    (sel : ('a, Types.enterprise_user_account) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "EnterpriseUserAccount" [ "EnterpriseUserAccount" ] sel

(** [on_mannequin sel] is [sel] on the objects of type [Mannequin], and [None] on the others. *)
let on_mannequin (sel : ('a, Types.mannequin) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Mannequin" [ "Mannequin" ] sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
