(** The enum [OrganizationInvitationType].

The possible organization invitation types.

{ul
 {- [`USER]: The invitation was to an existing user.}
 {- [`EMAIL]: The invitation was to an email address.}} *)

type t = Types.organization_invitation_type

let to_string : t -> string = function
  | `USER -> "USER"
  | `EMAIL -> "EMAIL"
  | `Unknown s -> s

let of_string : string -> t = function
  | "USER" -> `USER
  | "EMAIL" -> `EMAIL
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrganizationInvitationType" ~dec:of_string
         ~enc:to_string Jsont.string))
