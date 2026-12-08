(** The object type [RepositoryCodeowners].

Information extracted from a repository's [CODEOWNERS] file. *)

open Graphql_select

type t = Types.repository_codeowners

(** Any problems that were encountered while parsing the [CODEOWNERS] file. *)
let errors (sel : ('a, Types.repository_codeowners_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "errors" "RepositoryCodeownersError"
    Field.(non_null (list (non_null named)))
    sel
