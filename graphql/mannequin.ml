(** The object type [Mannequin].

A placeholder user for attribution of imported data on GitHub. *)

open Graphql_select

type t = Types.mannequin

(** A URL pointing to the GitHub App's public avatar.

{ul
 {- [size]: The size of the resulting square image.}} *)
let avatar_url ?size () : (Types.uri, t) Selection.t =
  Field.scalar "avatarUrl" "URI"
    Field.(non_null named)
    ~args:[ Field.opt "size" "Int" Scalar.int size ]
    Uri.jsont

(** The user that has claimed the data attributed to this mannequin. *)
let claimant (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.obj "claimant" "User" Field.named sel

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** The mannequin's email on the source instance. *)
let email : (string option, t) Selection.t =
  Field.scalar "email" "String" Field.named Jsont.string

(** The Node ID of the Mannequin object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** The username of the actor. *)
let login : (string, t) Selection.t =
  Field.scalar "login" "String" Field.(non_null named) Jsont.string

(** The display name of the imported mannequin. *)
let name : (string option, t) Selection.t =
  Field.scalar "name" "String" Field.named Jsont.string

(** The HTML path to this resource. *)
let resource_path : (Types.uri, t) Selection.t =
  Field.scalar "resourcePath" "URI" Field.(non_null named) Uri.jsont

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The URL to this resource. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [Mannequin] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"Mannequin" sel ids
