(** The object type [SponsorshipNewsletter].

An update sent to sponsors of a user or organization on GitHub Sponsors. *)

open Graphql_select

type t = Types.sponsorship_newsletter

(** The author of the newsletter. *)
let author (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "author" "User" Field.named sel

(** The contents of the newsletter, the message the sponsorable wanted to give. *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The Node ID of the SponsorshipNewsletter object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Indicates if the newsletter has been made available to sponsors. *)
let is_published : (bool, t) Selection.t =
  Field.scalar "isPublished" "Boolean" Field.(non_null named) Jsont.bool

(** The user or organization this newsletter is from. *)
let sponsorable (sel : ('a, Types.sponsorable) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sponsorable" "Sponsorable" Field.(non_null named) sel

(** The subject of the newsletter, what it's about. *)
let subject : (string, t) Selection.t =
  Field.scalar "subject" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [SponsorshipNewsletter] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SponsorshipNewsletter" sel ids
