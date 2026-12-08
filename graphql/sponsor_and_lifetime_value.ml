(** The object type [SponsorAndLifetimeValue].

A GitHub account and the total amount in USD they've paid for sponsorships to a particular maintainer. Does not include payments made via Patreon. *)

open Graphql_select

type t = Types.sponsor_and_lifetime_value

(** The amount in cents. *)
let amount_in_cents : (int64, t) Selection.t =
  Field.scalar "amountInCents" "Int" Field.(non_null named) Scalar.int

(** The amount in USD, formatted as a string. *)
let formatted_amount : (string, t) Selection.t =
  Field.scalar "formattedAmount" "String" Field.(non_null named) Jsont.string

(** The sponsor's GitHub account. *)
let sponsor (sel : ('a, Types.sponsorable) Selection.t) : ('a, t) Selection.t =
  Field.obj "sponsor" "Sponsorable" Field.(non_null named) sel

(** The maintainer's GitHub account. *)
let sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorable" "Sponsorable" Field.(non_null named) sel
