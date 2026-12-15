(** The input object [CheckAnnotationData].

Information from a check run analysis to specific lines of code. *)

open Graphql_select

type t = Types.check_annotation_data

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~path ~location ~annotation_level ~message () |> clear_title]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_title t] is [t] with the field [title] set to [null], whatever [make] gave it. This is not the same as leaving [~title] out of [make]: see {!make}. *)
let clear_title (t : t) : t = Input.clear "title" t

(** [clear_raw_details t] is [t] with the field [rawDetails] set to [null], whatever [make] gave it. This is not the same as leaving [~raw_details] out of [make]: see {!make}. *)
let clear_raw_details (t : t) : t = Input.clear "rawDetails" t
