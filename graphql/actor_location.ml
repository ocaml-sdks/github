(** The object type [ActorLocation].

Location information for an actor *)

open Graphql_select

type t = Types.actor_location

(** City *)
let city : (string option, t) Selection.t =
  Field.scalar "city" "String" Field.named Jsont.string

(** Country name *)
let country : (string option, t) Selection.t =
  Field.scalar "country" "String" Field.named Jsont.string

(** Country code *)
let country_code : (string option, t) Selection.t =
  Field.scalar "countryCode" "String" Field.named Jsont.string

(** Region name *)
let region : (string option, t) Selection.t =
  Field.scalar "region" "String" Field.named Jsont.string

(** Region or state code *)
let region_code : (string option, t) Selection.t =
  Field.scalar "regionCode" "String" Field.named Jsont.string
