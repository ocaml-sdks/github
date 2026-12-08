(** The enum [RepositoryPermission].

The access level to a repository

{ul
 {- [`ADMIN]: Can read, clone, and push to this repository. Can also manage issues, pull requests, and repository settings, including adding collaborators}
 {- [`MAINTAIN]: Can read, clone, and push to this repository. They can also manage issues, pull requests, and some repository settings}
 {- [`WRITE]: Can read, clone, and push to this repository. Can also manage issues and pull requests}
 {- [`MODERATE]: Can read and clone this repository. Can also moderate and edit issues and manage pull requests without write access}
 {- [`TRIAGE_PLUS]: Can read and clone this repository. Can also moderate and edit issues and manage pull requests without write access}
 {- [`TRIAGE]: Can read and clone this repository. Can also manage issues and pull requests}
 {- [`READ]: Can read and clone this repository. Can also open and comment on issues and pull requests}} *)

type t = Types.repository_permission

let to_string : t -> string = function
  | `ADMIN -> "ADMIN"
  | `MAINTAIN -> "MAINTAIN"
  | `WRITE -> "WRITE"
  | `MODERATE -> "MODERATE"
  | `TRIAGE_PLUS -> "TRIAGE_PLUS"
  | `TRIAGE -> "TRIAGE"
  | `READ -> "READ"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ADMIN" -> `ADMIN
  | "MAINTAIN" -> `MAINTAIN
  | "WRITE" -> `WRITE
  | "MODERATE" -> `MODERATE
  | "TRIAGE_PLUS" -> `TRIAGE_PLUS
  | "TRIAGE" -> `TRIAGE
  | "READ" -> `READ
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryPermission" ~dec:of_string ~enc:to_string
         Jsont.string))
