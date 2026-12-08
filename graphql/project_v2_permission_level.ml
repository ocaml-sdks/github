(** The enum [ProjectV2PermissionLevel].

The possible roles of a collaborator on a project.

{ul
 {- [`READ]: The collaborator can view the project}
 {- [`WRITE]: The collaborator can view and edit the project}
 {- [`ADMIN]: The collaborator can view, edit, and maange the settings of the project}} *)

type t = Types.project_v2_permission_level

let to_string : t -> string = function
  | `READ -> "READ"
  | `WRITE -> "WRITE"
  | `ADMIN -> "ADMIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "READ" -> `READ
  | "WRITE" -> `WRITE
  | "ADMIN" -> `ADMIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ProjectV2PermissionLevel" ~dec:of_string ~enc:to_string
         Jsont.string))
