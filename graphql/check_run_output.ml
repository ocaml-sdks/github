(** The input object [CheckRunOutput].

Descriptive details about the check run. *)

open Graphql_select

type t = Types.check_run_output

(** [make ()] is the input object with the fields given.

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

(** [clear_text t] is [t] with [text] set to [null]. *)
let clear_text (t : t) : t = Input.clear "text" t

(** [clear_annotations t] is [t] with [annotations] set to [null]. *)
let clear_annotations (t : t) : t = Input.clear "annotations" t

(** [clear_images t] is [t] with [images] set to [null]. *)
let clear_images (t : t) : t = Input.clear "images" t
