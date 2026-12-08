(** The object type [SponsorshipConnection].

A list of sponsorships either from the subject or received by the subject. *)

open Graphql_select

type t = Types.sponsorship_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.sponsorship_edge) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "edges" "SponsorshipEdge" Field.(list named) sel

(** Identifies the total count of items in the connection. *)
let total_count : (int, t) Selection.t =
  Field.scalar "totalCount" "Int" Field.(non_null named) Scalar.small_int

(** The total amount in cents of all recurring sponsorships in the connection whose amount you can view. Does not include one-time sponsorships. *)
let total_recurring_monthly_price_in_cents : (int64, t) Selection.t =
  Field.scalar "totalRecurringMonthlyPriceInCents" "Int"
    Field.(non_null named)
    Scalar.int

(** The total amount in USD of all recurring sponsorships in the connection whose amount you can view. Does not include one-time sponsorships. *)
let total_recurring_monthly_price_in_dollars : (int, t) Selection.t =
  Field.scalar "totalRecurringMonthlyPriceInDollars" "Int"
    Field.(non_null named)
    Scalar.small_int
