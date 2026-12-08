(** The input object [CheckRunOutputImage].

Images attached to the check run output displayed in the GitHub pull request UI. *)

open Graphql_select

type t = Types.check_run_output_image

(** [make ()] is the input object with the fields given.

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

(** [clear_caption t] is [t] with [caption] set to [null]. *)
let clear_caption (t : t) : t = Input.clear "caption" t
