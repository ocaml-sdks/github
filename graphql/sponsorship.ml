(** The object type [Sponsorship].

A sponsorship relationship between a sponsor and a maintainer *)

open Graphql_select

type t = Types.sponsorship

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the Sponsorship object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether the sponsorship is active. False implies the sponsor is a past sponsor of the maintainer, while true implies they are a current sponsor. *)
let is_active : (bool, t) Selection.t =
  Field.scalar "isActive" "Boolean" Field.(non_null named) Jsont.bool

(** Whether this sponsorship represents a one-time payment versus a recurring sponsorship. *)
let is_one_time_payment : (bool, t) Selection.t =
  Field.scalar "isOneTimePayment" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the sponsor has chosen to receive sponsorship update emails sent from the sponsorable. Only returns a non-null value when the viewer has permission to know this. *)
let is_sponsor_opted_into_email : (bool option, t) Selection.t =
  Field.scalar "isSponsorOptedIntoEmail" "Boolean" Field.named Jsont.bool

include (
  struct
    let maintainer (sel : ('a, Types.user) Selection.t) : ('a, t) Selection.t =
      Field.obj "maintainer" "User" Field.(non_null named) sel
  end :
    sig
      val maintainer : ('a, Types.user) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "`Sponsorship.maintainer` will be removed. Use \
         `Sponsorship.sponsorable` instead. Removal on 2020-04-01 UTC."]
      (** The entity that is being sponsored *)
    end)

(** The platform that was most recently used to pay for the sponsorship. *)
let payment_source : (Types.sponsorship_payment_source option, t) Selection.t =
  Field.scalar "paymentSource" "SponsorshipPaymentSource" Field.named
    Sponsorship_payment_source.jsont

(** The privacy level for this sponsorship. *)
let privacy_level : (Types.sponsorship_privacy, t) Selection.t =
  Field.scalar "privacyLevel" "SponsorshipPrivacy"
    Field.(non_null named)
    Sponsorship_privacy.jsont

include (
  struct
    let sponsor (sel : ('a, Types.user) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "sponsor" "User" Field.named sel
  end :
    sig
      val sponsor : ('a, Types.user) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "`Sponsorship.sponsor` will be removed. Use \
         `Sponsorship.sponsorEntity` instead. Removal on 2020-10-01 UTC."]
      (** The user that is sponsoring. Returns null if the sponsorship is private or if sponsor is not a user. *)
    end)

(** The user or organization that is sponsoring, if you have permission to view them. *)
let sponsor_entity (sel : ('a, Types.sponsor) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "sponsorEntity" "Sponsor" Field.named sel

(** The entity that is being sponsored *)
let sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorable" "Sponsorable" Field.(non_null named) sel

(** The associated sponsorship tier *)
let tier (sel : ('a, Types.sponsors_tier) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "tier" "SponsorsTier" Field.named sel

(** Identifies the date and time when the current tier was chosen for this sponsorship. *)
let tier_selected_at : (Ptime.t option, t) Selection.t =
  Field.scalar "tierSelectedAt" "DateTime" Field.named Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [Sponsorship] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Sponsorship" sel ids
