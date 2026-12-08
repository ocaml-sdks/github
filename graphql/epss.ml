(** The object type [EPSS].

The Exploit Prediction Scoring System *)

open Graphql_select

type t = Types.epss

(** The EPSS percentage represents the likelihood of a CVE being exploited. *)
let percentage : (float option, t) Selection.t =
  Field.scalar "percentage" "Float" Field.named Jsont.number

(** The EPSS percentile represents the relative rank of the CVE's likelihood of being exploited compared to other CVEs. *)
let percentile : (float option, t) Selection.t =
  Field.scalar "percentile" "Float" Field.named Jsont.number
