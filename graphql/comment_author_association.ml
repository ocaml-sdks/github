(** The enum [CommentAuthorAssociation].

A comment author association with repository.

{ul
 {- [`MEMBER]: Author is a member of the organization that owns the repository.}
 {- [`OWNER]: Author is the owner of the repository.}
 {- [`MANNEQUIN]: Author is a placeholder for an unclaimed user.}
 {- [`COLLABORATOR]: Author has been invited to collaborate on the repository.}
 {- [`CONTRIBUTOR]: Author has previously committed to the repository.}
 {- [`FIRST_TIME_CONTRIBUTOR]: Author has not previously committed to the repository.}
 {- [`FIRST_TIMER]: Author has not previously committed to GitHub.}
 {- [`NONE]: Author has no association with the repository.}} *)

type t = Types.comment_author_association

let to_string : t -> string = function
  | `MEMBER -> "MEMBER"
  | `OWNER -> "OWNER"
  | `MANNEQUIN -> "MANNEQUIN"
  | `COLLABORATOR -> "COLLABORATOR"
  | `CONTRIBUTOR -> "CONTRIBUTOR"
  | `FIRST_TIME_CONTRIBUTOR -> "FIRST_TIME_CONTRIBUTOR"
  | `FIRST_TIMER -> "FIRST_TIMER"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "MEMBER" -> `MEMBER
  | "OWNER" -> `OWNER
  | "MANNEQUIN" -> `MANNEQUIN
  | "COLLABORATOR" -> `COLLABORATOR
  | "CONTRIBUTOR" -> `CONTRIBUTOR
  | "FIRST_TIME_CONTRIBUTOR" -> `FIRST_TIME_CONTRIBUTOR
  | "FIRST_TIMER" -> `FIRST_TIMER
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CommentAuthorAssociation" ~dec:of_string ~enc:to_string
         Jsont.string))
