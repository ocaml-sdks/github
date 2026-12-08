(** The enum [GitSignatureState].

The state of a Git signature.

{ul
 {- [`VALID]: Valid signature and verified by GitHub}
 {- [`INVALID]: Invalid signature}
 {- [`MALFORMED_SIG]: Malformed signature}
 {- [`UNKNOWN_KEY]: Key used for signing not known to GitHub}
 {- [`BAD_EMAIL]: Invalid email used for signing}
 {- [`UNVERIFIED_EMAIL]: Email used for signing unverified on GitHub}
 {- [`NO_USER]: Email used for signing not known to GitHub}
 {- [`UNKNOWN_SIG_TYPE]: Unknown signature type}
 {- [`UNSIGNED]: Unsigned}
 {- [`GPGVERIFY_UNAVAILABLE]: Internal error - the GPG verification service is unavailable at the moment}
 {- [`GPGVERIFY_ERROR]: Internal error - the GPG verification service misbehaved}
 {- [`NOT_SIGNING_KEY]: The usage flags for the key that signed this don't allow signing}
 {- [`EXPIRED_KEY]: Signing key expired}
 {- [`OCSP_PENDING]: Valid signature, pending certificate revocation checking}
 {- [`OCSP_ERROR]: Valid signature, though certificate revocation check failed}
 {- [`BAD_CERT]: The signing certificate or its chain could not be verified}
 {- [`OCSP_REVOKED]: One or more certificates in chain has been revoked}} *)

type t = Types.git_signature_state

let to_string : t -> string = function
  | `VALID -> "VALID"
  | `INVALID -> "INVALID"
  | `MALFORMED_SIG -> "MALFORMED_SIG"
  | `UNKNOWN_KEY -> "UNKNOWN_KEY"
  | `BAD_EMAIL -> "BAD_EMAIL"
  | `UNVERIFIED_EMAIL -> "UNVERIFIED_EMAIL"
  | `NO_USER -> "NO_USER"
  | `UNKNOWN_SIG_TYPE -> "UNKNOWN_SIG_TYPE"
  | `UNSIGNED -> "UNSIGNED"
  | `GPGVERIFY_UNAVAILABLE -> "GPGVERIFY_UNAVAILABLE"
  | `GPGVERIFY_ERROR -> "GPGVERIFY_ERROR"
  | `NOT_SIGNING_KEY -> "NOT_SIGNING_KEY"
  | `EXPIRED_KEY -> "EXPIRED_KEY"
  | `OCSP_PENDING -> "OCSP_PENDING"
  | `OCSP_ERROR -> "OCSP_ERROR"
  | `BAD_CERT -> "BAD_CERT"
  | `OCSP_REVOKED -> "OCSP_REVOKED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "VALID" -> `VALID
  | "INVALID" -> `INVALID
  | "MALFORMED_SIG" -> `MALFORMED_SIG
  | "UNKNOWN_KEY" -> `UNKNOWN_KEY
  | "BAD_EMAIL" -> `BAD_EMAIL
  | "UNVERIFIED_EMAIL" -> `UNVERIFIED_EMAIL
  | "NO_USER" -> `NO_USER
  | "UNKNOWN_SIG_TYPE" -> `UNKNOWN_SIG_TYPE
  | "UNSIGNED" -> `UNSIGNED
  | "GPGVERIFY_UNAVAILABLE" -> `GPGVERIFY_UNAVAILABLE
  | "GPGVERIFY_ERROR" -> `GPGVERIFY_ERROR
  | "NOT_SIGNING_KEY" -> `NOT_SIGNING_KEY
  | "EXPIRED_KEY" -> `EXPIRED_KEY
  | "OCSP_PENDING" -> `OCSP_PENDING
  | "OCSP_ERROR" -> `OCSP_ERROR
  | "BAD_CERT" -> `BAD_CERT
  | "OCSP_REVOKED" -> `OCSP_REVOKED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"GitSignatureState" ~dec:of_string ~enc:to_string
         Jsont.string))
