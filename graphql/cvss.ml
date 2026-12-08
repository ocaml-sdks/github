(** The object type [CVSS].

The Common Vulnerability Scoring System *)

open Graphql_select

type t = Types.cvss

(** The CVSS score associated with this advisory *)
let score : (float, t) Selection.t =
  Field.scalar "score" "Float" Field.(non_null named) Jsont.number

(** The CVSS vector string associated with this advisory *)
let vector_string : (string option, t) Selection.t =
  Field.scalar "vectorString" "String" Field.named Jsont.string
