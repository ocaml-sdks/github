(** The enum [OrgRemoveBillingManagerAuditEntryReason].

The reason a billing manager was removed from an Organization.

{ul
 {- [`TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE]: The organization required 2FA of its billing managers and this user did not have 2FA enabled.}
 {- [`SAML_EXTERNAL_IDENTITY_MISSING]: SAML external identity missing}
 {- [`SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY]: SAML SSO enforcement requires an external identity}} *)

type t = Types.org_remove_billing_manager_audit_entry_reason

let to_string : t -> string = function
  | `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE ->
      "TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE"
  | `SAML_EXTERNAL_IDENTITY_MISSING -> "SAML_EXTERNAL_IDENTITY_MISSING"
  | `SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY ->
      "SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE" ->
      `TWO_FACTOR_REQUIREMENT_NON_COMPLIANCE
  | "SAML_EXTERNAL_IDENTITY_MISSING" -> `SAML_EXTERNAL_IDENTITY_MISSING
  | "SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY" ->
      `SAML_SSO_ENFORCEMENT_REQUIRES_EXTERNAL_IDENTITY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgRemoveBillingManagerAuditEntryReason" ~dec:of_string
         ~enc:to_string Jsont.string))
