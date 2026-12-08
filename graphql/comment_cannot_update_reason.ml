(** The enum [CommentCannotUpdateReason].

The possible errors that will prevent a user from updating a comment.

{ul
 {- [`ARCHIVED]: Unable to create comment because repository is archived.}
 {- [`INSUFFICIENT_ACCESS]: You must be the author or have write access to this repository to update this comment.}
 {- [`LOCKED]: Unable to create comment because issue is locked.}
 {- [`LOGIN_REQUIRED]: You must be logged in to update this comment.}
 {- [`MAINTENANCE]: Repository is under maintenance.}
 {- [`VERIFIED_EMAIL_REQUIRED]: At least one email address must be verified to update this comment.}
 {- [`DENIED]: You cannot update this comment}} *)

type t = Types.comment_cannot_update_reason

let to_string : t -> string = function
  | `ARCHIVED -> "ARCHIVED"
  | `INSUFFICIENT_ACCESS -> "INSUFFICIENT_ACCESS"
  | `LOCKED -> "LOCKED"
  | `LOGIN_REQUIRED -> "LOGIN_REQUIRED"
  | `MAINTENANCE -> "MAINTENANCE"
  | `VERIFIED_EMAIL_REQUIRED -> "VERIFIED_EMAIL_REQUIRED"
  | `DENIED -> "DENIED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ARCHIVED" -> `ARCHIVED
  | "INSUFFICIENT_ACCESS" -> `INSUFFICIENT_ACCESS
  | "LOCKED" -> `LOCKED
  | "LOGIN_REQUIRED" -> `LOGIN_REQUIRED
  | "MAINTENANCE" -> `MAINTENANCE
  | "VERIFIED_EMAIL_REQUIRED" -> `VERIFIED_EMAIL_REQUIRED
  | "DENIED" -> `DENIED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"CommentCannotUpdateReason" ~dec:of_string ~enc:to_string
         Jsont.string))
