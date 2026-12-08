(** The enum [OrgCreateAuditEntryBillingPlan].

The billing plans available for organizations.

{ul
 {- [`FREE]: Free Plan}
 {- [`BUSINESS]: Team Plan}
 {- [`BUSINESS_PLUS]: Enterprise Cloud Plan}
 {- [`UNLIMITED]: Legacy Unlimited Plan}
 {- [`TIERED_PER_SEAT]: Tiered Per Seat Plan}} *)

type t = Types.org_create_audit_entry_billing_plan

let to_string : t -> string = function
  | `FREE -> "FREE"
  | `BUSINESS -> "BUSINESS"
  | `BUSINESS_PLUS -> "BUSINESS_PLUS"
  | `UNLIMITED -> "UNLIMITED"
  | `TIERED_PER_SEAT -> "TIERED_PER_SEAT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "FREE" -> `FREE
  | "BUSINESS" -> `BUSINESS
  | "BUSINESS_PLUS" -> `BUSINESS_PLUS
  | "UNLIMITED" -> `UNLIMITED
  | "TIERED_PER_SEAT" -> `TIERED_PER_SEAT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrgCreateAuditEntryBillingPlan" ~dec:of_string
         ~enc:to_string Jsont.string))
