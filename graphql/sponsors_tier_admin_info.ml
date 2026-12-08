(** The object type [SponsorsTierAdminInfo].

SponsorsTier information only visible to users that can administer the associated Sponsors listing. *)

open Graphql_select

type t = Types.sponsors_tier_admin_info

(** Indicates whether this tier is still a work in progress by the sponsorable and not yet published to the associated GitHub Sponsors profile. Draft tiers cannot be used for new sponsorships and will not be in use on existing sponsorships. Draft tiers cannot be seen by anyone but the admins of the GitHub Sponsors profile. *)
let is_draft : (bool, t) Selection.t =
  Field.scalar "isDraft" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether this tier is published to the associated GitHub Sponsors profile. Published tiers are visible to anyone who can see the GitHub Sponsors profile, and are available for use in sponsorships if the GitHub Sponsors profile is publicly visible. *)
let is_published : (bool, t) Selection.t =
  Field.scalar "isPublished" "Boolean" Field.(non_null named) Jsont.bool

(** Indicates whether this tier has been retired from the associated GitHub Sponsors profile. Retired tiers are no longer shown on the GitHub Sponsors profile and cannot be chosen for new sponsorships. Existing sponsorships may still use retired tiers if the sponsor selected the tier before it was retired. *)
let is_retired : (bool, t) Selection.t =
  Field.scalar "isRetired" "Boolean" Field.(non_null named) Jsont.bool

(** The sponsorships using this tier.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [include_private]: Whether or not to return private sponsorships using this tier. Defaults to only returning public sponsorships on this tier.}
 {- [order_by]: Ordering options for sponsorships returned from this connection. If left blank, the sponsorships will be ordered based on relevancy to the viewer.}} *)
let sponsorships ?after ?before ?first ?last ?include_private ?order_by
    (sel : ('a, Types.sponsorship_connection) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "sponsorships" "SponsorshipConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "includePrivate" "Boolean" Jsont.bool include_private;
        Field.opt "orderBy" "SponsorshipOrder" Input.jsont
          (order_by : Types.sponsorship_order option);
      ]
    sel
