(** The object type [StripeConnectAccount].

A Stripe Connect account for receiving sponsorship funds from GitHub Sponsors. *)

open Graphql_select

type t = Types.stripe_connect_account

(** The account number used to identify this Stripe Connect account. *)
let account_id : (string, t) Selection.t =
  Field.scalar "accountId" "String" Field.(non_null named) Jsont.string

(** The name of the country or region of an external account, such as a bank account, tied to the Stripe Connect account. Will only return a value when queried by the maintainer of the associated GitHub Sponsors profile themselves, or by an admin of the sponsorable organization. *)
let billing_country_or_region : (string option, t) Selection.t =
  Field.scalar "billingCountryOrRegion" "String" Field.named Jsont.string

(** The name of the country or region of the Stripe Connect account. Will only return a value when queried by the maintainer of the associated GitHub Sponsors profile themselves, or by an admin of the sponsorable organization. *)
let country_or_region : (string option, t) Selection.t =
  Field.scalar "countryOrRegion" "String" Field.named Jsont.string

(** Whether this Stripe Connect account is currently in use for the associated GitHub Sponsors profile. *)
let is_active : (bool, t) Selection.t =
  Field.scalar "isActive" "Boolean" Field.(non_null named) Jsont.bool

(** The GitHub Sponsors profile associated with this Stripe Connect account. *)
let sponsors_listing (sel : ('a, Types.sponsors_listing) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorsListing" "SponsorsListing" Field.(non_null named) sel

(** The URL to access this Stripe Connect account on Stripe's website. *)
let stripe_dashboard_url : (Types.uri, t) Selection.t =
  Field.scalar "stripeDashboardUrl" "URI" Field.(non_null named) Uri.jsont
