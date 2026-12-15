(** The input object [CheckRunOutputImage].

Images attached to the check run output displayed in the GitHub pull request UI. *)

open Graphql_select

type t = Types.check_run_output_image

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make ~alt ~image_url () |> clear_caption]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [alt]: The alternative text for the image.}
 {- [image_url]: The full URL of the image.}
 {- [caption]: A short image description.}} *)
let make ~alt ~image_url ?caption () : t =
  Input.make
    [
      Input.field "alt" Jsont.string alt;
      Input.field "imageUrl" Uri.jsont image_url;
      Input.opt "caption" Jsont.string caption;
    ]

(** [clear_caption t] is [t] with the field [caption] set to [null], whatever [make] gave it. This is not the same as leaving [~caption] out of [make]: see {!make}. *)
let clear_caption (t : t) : t = Input.clear "caption" t
