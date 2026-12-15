(** The input object [CheckRunOutput].

Descriptive details about the check run. *)

open Graphql_select

type t = Types.check_run_output

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~title ~summary () |> clear_text]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [title]: A title to provide for this check run.}
 {- [summary]: The summary of the check run (supports Commonmark).}
 {- [text]: The details of the check run (supports Commonmark).}
 {- [annotations]: The annotations that are made as part of the check run.}
 {- [images]: Images attached to the check run output displayed in the GitHub pull request UI.}} *)
let make ~title ~summary ?text ?annotations ?images () : t =
  Input.make
    [
      Input.field "title" Jsont.string title;
      Input.field "summary" Jsont.string summary;
      Input.opt "text" Jsont.string text;
      Input.opt "annotations" (Jsont.list Input.jsont)
        (annotations : Types.check_annotation_data list option);
      Input.opt "images" (Jsont.list Input.jsont)
        (images : Types.check_run_output_image list option);
    ]

(** [clear_text t] is [t] with the field [text] set to [null], whatever [make] gave it. This is not the same as leaving [~text] out of [make]: see {!make}. *)
let clear_text (t : t) : t = Input.clear "text" t

(** [clear_annotations t] is [t] with the field [annotations] set to [null], whatever [make] gave it. This is not the same as leaving [~annotations] out of [make]: see {!make}. *)
let clear_annotations (t : t) : t = Input.clear "annotations" t

(** [clear_images t] is [t] with the field [images] set to [null], whatever [make] gave it. This is not the same as leaving [~images] out of [make]: see {!make}. *)
let clear_images (t : t) : t = Input.clear "images" t
