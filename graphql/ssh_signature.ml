(** The object type [SshSignature].

Represents an SSH signature on a Commit or Tag. *)

open Graphql_select

type t = Types.ssh_signature

(** Email used to sign this object. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** True if the signature is valid and verified by GitHub. *)
let is_valid : (bool, t) Selection.t =
  Field.scalar "isValid" "Boolean" Field.(non_null named) Jsont.bool

(** Hex-encoded fingerprint of the key that signed this object. *)
let key_fingerprint : (string option, t) Selection.t =
  Field.scalar "keyFingerprint" "String" Field.named Jsont.string

(** Payload for GPG signing object. Raw ODB object without the signature header. *)
let payload : (string, t) Selection.t =
  Field.scalar "payload" "String" Field.(non_null named) Jsont.string

(** ASCII-armored signature header from object. *)
let signature : (string, t) Selection.t =
  Field.scalar "signature" "String" Field.(non_null named) Jsont.string

(** GitHub user corresponding to the email signing this commit. *)
let signer (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "signer" "User" Field.named sel

(** The state of this signature. [VALID] if signature is valid and verified by GitHub, otherwise represents reason why signature is considered invalid. *)
let state : (Types.git_signature_state, t) Selection.t =
  Field.scalar "state" "GitSignatureState"
    Field.(non_null named)
    Git_signature_state.jsont

(** The date the signature was verified, if valid *)
let verified_at : (Ptime.t option, t) Selection.t =
  Field.scalar "verifiedAt" "DateTime" Field.named Scalar.date_time

(** True if the signature was made with GitHub's signing key. *)
let was_signed_by_git_hub : (bool, t) Selection.t =
  Field.scalar "wasSignedByGitHub" "Boolean" Field.(non_null named) Jsont.bool
