(** The interface [GitSignature].

Information about a signature (GPG or S/MIME) on a Commit or Tag. *)

open Graphql_select

type t = Types.git_signature

(** Email used to sign this object. *)
let email : (string, t) Selection.t =
  Field.scalar "email" "String" Field.(non_null named) Jsont.string

(** True if the signature is valid and verified by GitHub. *)
let is_valid : (bool, t) Selection.t =
  Field.scalar "isValid" "Boolean" Field.(non_null named) Jsont.bool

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

(** [on_gpg_signature sel] is [sel] on the objects of type [GpgSignature], and [None] on the others. *)
let on_gpg_signature (sel : ('a, Types.gpg_signature) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "GpgSignature" [ "GpgSignature" ] sel

(** [on_smime_signature sel] is [sel] on the objects of type [SmimeSignature], and [None] on the others. *)
let on_smime_signature (sel : ('a, Types.smime_signature) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SmimeSignature" [ "SmimeSignature" ] sel

(** [on_ssh_signature sel] is [sel] on the objects of type [SshSignature], and [None] on the others. *)
let on_ssh_signature (sel : ('a, Types.ssh_signature) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "SshSignature" [ "SshSignature" ] sel

(** [on_unknown_signature sel] is [sel] on the objects of type [UnknownSignature], and [None] on the others. *)
let on_unknown_signature (sel : ('a, Types.unknown_signature) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "UnknownSignature" [ "UnknownSignature" ] sel
