(** The enum [DefaultRepositoryPermissionField].

The possible base permissions for repositories.

{ul
 {- [`NONE]: No access}
 {- [`READ]: Can read repos by default}
 {- [`WRITE]: Can read and write repos by default}
 {- [`ADMIN]: Can read, write, and administrate repos by default}} *)

type t = Types.default_repository_permission_field

let to_string : t -> string = function
  | `NONE -> "NONE"
  | `READ -> "READ"
  | `WRITE -> "WRITE"
  | `ADMIN -> "ADMIN"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NONE" -> `NONE
  | "READ" -> `READ
  | "WRITE" -> `WRITE
  | "ADMIN" -> `ADMIN
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DefaultRepositoryPermissionField" ~dec:of_string
         ~enc:to_string Jsont.string))
