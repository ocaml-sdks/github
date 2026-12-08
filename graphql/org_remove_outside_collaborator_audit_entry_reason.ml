(** The enum [OrgRemoveOutsideCollaboratorAuditEntryReason].

The reason an outside collaborator was removed from an Organization.

{ul
 {- [`TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE]: The organization required 2FA of its billing managers and this user did not have 2FA enabled.}
 {- [`SAML_EXTERNAL_IDENTITY_MISSING]: SAML external identity missing}} *)

type t = Types.org_remove_outside_collaborator_audit_entry_reason

let to_string : t -> string = function
  | `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE ->
      "TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE"
  | `SAML_EXTERNAL_IDENTITY_MISSING -> "SAML_EXTERNAL_IDENTITY_MISSING"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE" ->
      `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE
  | "SAML_EXTERNAL_IDENTITY_MISSING" -> `SAML_EXTERNAL_IDENTITY_MISSING
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgRemoveOutsideCollaboratorAuditEntryReason"
         ~dec:of_string ~enc:to_string Jsont.string))
