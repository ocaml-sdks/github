(** The enum [TwoFactorCredentialSecurityType].

Filters by whether or not 2FA is enabled and if the method configured is considered secure or insecure.

{ul
 {- [`SECURE]: Has only secure methods of two-factor authentication.}
 {- [`INSECURE]: Has an insecure method of two-factor authentication. GitHub currently defines this as SMS two-factor authentication.}
 {- [`DISABLED]: No method of two-factor authentication.}} *)

type t = Types.two_factor_credential_security_type

let to_string : t -> string = function
  | `SECURE -> "SECURE"
  | `INSECURE -> "INSECURE"
  | `DISABLED -> "DISABLED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "SECURE" -> `SECURE
  | "INSECURE" -> `INSECURE
  | "DISABLED" -> `DISABLED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"TwoFactorCredentialSecurityType" ~dec:of_string
         ~enc:to_string Jsont.string))
