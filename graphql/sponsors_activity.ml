(** The object type [SponsorsActivity].

An event related to sponsorship activity. *)

open Graphql_select

type t = Types.sponsors_activity

(** What action this activity indicates took place. *)
let action : (Types.sponsors_activity_action, t) Selection.t =
  Field.scalar "action" "SponsorsActivityAction"
    Field.(non_null named)
    Sponsors_activity_action.jsont

(** The sponsor's current privacy level. *)
let current_privacy_level : (Types.sponsorship_privacy option, t) Selection.t =
  Field.scalar "currentPrivacyLevel" "SponsorshipPrivacy" Field.named
    Sponsorship_privacy.jsont

(** The Node ID of the SponsorsActivity object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The platform that was used to pay for the sponsorship. *)
let payment_source : (Types.sponsorship_payment_source option, t) Selection.t =
  Field.scalar "paymentSource" "SponsorshipPaymentSource" Field.named
    Sponsorship_payment_source.jsont

(** The tier that the sponsorship used to use, for tier change events. *)
let previous_sponsors_tier (sel : ('a, Types.sponsors_tier) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "previousSponsorsTier" "SponsorsTier" Field.named sel

(** The user or organization who triggered this activity and was/is sponsoring the sponsorable. *)
let sponsor (sel : ('a, Types.sponsor) Selection.t) : ('a option, t) Selection.t
    =
  Field.obj "sponsor" "Sponsor" Field.named sel

(** The user or organization that is being sponsored, the maintainer. *)
let sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorable" "Sponsorable" Field.(non_null named) sel

(** The associated sponsorship tier. *)
let sponsors_tier (sel : ('a, Types.sponsors_tier) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "sponsorsTier" "SponsorsTier" Field.named sel

(** The timestamp of this event. *)
let timestamp : (Ptime.t option, t) Selection.t =
  Field.scalar "timestamp" "DateTime" Field.named Scalar.date_time

(** Was this sponsorship made alongside other sponsorships at the same time from the same sponsor? *)
let via_bulk_sponsorship : (bool, t) Selection.t =
  Field.scalar "viaBulkSponsorship" "Boolean" Field.(non_null named) Jsont.bool

(** [lookup sel ids] is [sel] on the objects of type [SponsorsActivity] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SponsorsActivity" sel ids
