(** The object type [UserListSuggestion].

Represents a suggested user list. *)

open Graphql_select

type t = Types.user_list_suggestion

(** The ID of the suggested user list *)
let id : (t Id.t option, t) Selection.t =
  Field.scalar "id" "ID" Field.named Id.jsont

(** The name of the suggested user list *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string
