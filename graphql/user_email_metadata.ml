(** The object type [UserEmailMetadata].

Email attributes from External Identity *)

open Graphql_select

type t = Types.user_email_metadata

(** Boolean to identify primary emails *)
let primary : (bool option, t) Selection.t =
  Field.scalar "primary" "Boolean" Field.named Jsont.bool

(** Type of email *)
let type_ : (string option, t) Selection.t =
  Field.scalar "type" "String" Field.named Jsont.string

(** Email id *)
let value : (string, t) Selection.t =
  Field.scalar "value" "String" Field.(non_null named) Jsont.string
