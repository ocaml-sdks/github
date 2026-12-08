(** The object type [IssueTemplate].

A repository issue template. *)

open Graphql_select

type t = Types.issue_template

(** The template purpose. *)
let about : (string option, t) Selection.t =
  Field.scalar "about" "String" Field.named Jsont.string

(** The suggested assignees.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let assignees ?after ?before ?first ?last
    (sel : ('a, Types.user_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "assignees" "UserConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The suggested issue body. *)
let body : (string option, t) Selection.t =
  Field.scalar "body" "String" Field.named Jsont.string

(** The template filename. *)
let filename : (string, t) Selection.t =
  Field.scalar "filename" "String" Field.(non_null named) Jsont.string

(** The suggested issue labels

{ul
 {- [order_by]: Ordering options for labels returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let labels ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.label_connection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "labels" "LabelConnection" Field.named
    ~args:
      [
        Field.opt "orderBy" "LabelOrder" Input.jsont
          (order_by : Types.label_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The template name. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The suggested issue title. *)
let title : (string option, t) Selection.t =
  Field.scalar "title" "String" Field.named Jsont.string

(** The suggested issue type *)
let type_ (sel : ('a, Types.issue_type) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "type" "IssueType" Field.named sel
