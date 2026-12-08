(** The enum [PatchStatus].

The possible types of patch statuses.

{ul
 {- [`ADDED]: The file was added. Git status 'A'.}
 {- [`DELETED]: The file was deleted. Git status 'D'.}
 {- [`RENAMED]: The file was renamed. Git status 'R'.}
 {- [`COPIED]: The file was copied. Git status 'C'.}
 {- [`MODIFIED]: The file's contents were changed. Git status 'M'.}
 {- [`CHANGED]: The file's type was changed. Git status 'T'.}} *)

type t = Types.patch_status

let to_string : t -> string = function
  | `ADDED -> "ADDED"
  | `DELETED -> "DELETED"
  | `RENAMED -> "RENAMED"
  | `COPIED -> "COPIED"
  | `MODIFIED -> "MODIFIED"
  | `CHANGED -> "CHANGED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ADDED" -> `ADDED
  | "DELETED" -> `DELETED
  | "RENAMED" -> `RENAMED
  | "COPIED" -> `COPIED
  | "MODIFIED" -> `MODIFIED
  | "CHANGED" -> `CHANGED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PatchStatus" ~dec:of_string ~enc:to_string Jsont.string))
