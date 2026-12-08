(** The enum [ProjectV2Roles].

The possible roles of a collaborator on a project.

{ul
 {- [`NONE]: The collaborator has no direct access to the project}
 {- [`READER]: The collaborator can view the project}
 {- [`WRITER]: The collaborator can view and edit the project}
 {- [`ADMIN]: The collaborator can view, edit, and maange the settings of the project}} *)

type t = Types.project_v2_roles

let to_string : t -> string = function
  | `NONE -> "NONE"
  | `READER -> "READER"
  | `WRITER -> "WRITER"
  | `ADMIN -> "ADMIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NONE" -> `NONE
  | "READER" -> `READER
  | "WRITER" -> `WRITER
  | "ADMIN" -> `ADMIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2Roles" ~dec:of_string ~enc:to_string
         Jsont.string))
