(** The input object [CheckAnnotationData].

Information from a check run analysis to specific lines of code. *)

open Graphql_select

type t = Types.check_annotation_data

(** [make ()] is the input object with the fields given.

{ul
 {- [path]: The path of the file to add an annotation to.}
 {- [location]: The location of the annotation}
 {- [annotation_level]: Represents an annotation's information level}
 {- [message]: A short description of the feedback for these lines of code.}
 {- [title]: The title that represents the annotation.}
 {- [raw_details]: Details about this annotation.}} *)
let make ~path ~(location : Types.check_annotation_range) ~annotation_level
    ~message ?title ?raw_details () : t =
  Input.make
    [
      Input.field "path" Jsont.string path;
      Input.field "location" Input.jsont location;
      Input.field "annotationLevel" Check_annotation_level.jsont
        annotation_level;
      Input.field "message" Jsont.string message;
      Input.opt "title" Jsont.string title;
      Input.opt "rawDetails" Jsont.string raw_details;
    ]

(** [clear_title t] is [t] with [title] set to [null]. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_raw_details t] is [t] with [rawDetails] set to [null]. *)
let clear_raw_details (t : t) : t = Input.clear "rawDetails" t
