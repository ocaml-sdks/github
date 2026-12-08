(** The object type [RequiredStatusCheckDescription].

Represents a required status check for a protected branch, but not any specific run of that check. *)

open Graphql_select

type t = Types.required_status_check_description

(** The App that must provide this status in order for it to be accepted. *)
let app (sel : ('a, Types.app) Selection.t) : ('a option, t) Selection.t =
  Field.obj "app" "App" Field.named sel

(** The name of this status. *)
let context : (string, t) Selection.t =
  Field.scalar "context" "String" Field.(non_null named) Jsont.string
