(** The enum [IssueFieldVisibility].

The visibility of an issue field.

{ul
 {- [`ORG_ONLY]: Visible to members of the owning organization and, where repository context is supplied, collaborators on that repository.}
 {- [`RESTRICTED]: Visible to the owner and to collaborators on the repository the field is read through.}
 {- [`ALL]: Visible to everyone who can see the issue.}} *)

type t = Types.issue_field_visibility

let to_string : t -> string = function
  | `ORG_ONLY -> "ORG_ONLY"
  | `RESTRICTED -> "RESTRICTED"
  | `ALL -> "ALL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ORG_ONLY" -> `ORG_ONLY
  | "RESTRICTED" -> `RESTRICTED
  | "ALL" -> `ALL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IssueFieldVisibility" ~dec:of_string ~enc:to_string
         Jsont.string))
