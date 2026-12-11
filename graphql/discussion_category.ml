(** The object type [DiscussionCategory].

A category for discussions in a repository. *)

open Graphql_select

type t = Types.discussion_category

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A description of this category. *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** An emoji representing this category. *)
let emoji : (string, t) Selection.t =
  Field.scalar "emoji" "String" Field.(non_null named) Jsont.string

(** This category's emoji rendered as HTML. *)
let emoji_html : (Types.html, t) Selection.t =
  Field.scalar "emojiHTML" "HTML" Field.(non_null named) Html.jsont

(** The Node ID of the DiscussionCategory object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not discussions in this category support choosing an answer with the markDiscussionCommentAsAnswer mutation. *)
let is_answerable : (bool, t) Selection.t =
  Field.scalar "isAnswerable" "Boolean" Field.(non_null named) Jsont.bool

(** The name of this category. *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** The repository associated with this node. *)
let repository (sel : ('a, Types.repository) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "repository" "Repository" Field.(non_null named) sel

(** The slug of this category. *)
let slug : (string, t) Selection.t =
  Field.scalar "slug" "String" Field.(non_null named) Jsont.string

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** [lookup sel ids] is [sel] on the objects of type [DiscussionCategory] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"DiscussionCategory" sel ids
