(** The object type [License].

A repository's open source license *)

open Graphql_select

type t = Types.license

(** The full text of the license *)
let body : (string, t) Selection.t =
  Field.scalar "body" "String" Field.(non_null named) Jsont.string

(** The conditions set by the license *)
let conditions (sel : ('a, Types.license_rule) Selection.t) :
    ('a option list, t) Selection.t =
  Field.obj "conditions" "LicenseRule" Field.(non_null (list named)) sel

(** A human-readable description of the license *)
let description : (string option, t) Selection.t =
  Field.scalar "description" "String" Field.named Jsont.string

(** Whether the license should be featured *)
let featured : (bool, t) Selection.t =
  Field.scalar "featured" "Boolean" Field.(non_null named) Jsont.bool

(** Whether the license should be displayed in license pickers *)
let hidden : (bool, t) Selection.t =
  Field.scalar "hidden" "Boolean" Field.(non_null named) Jsont.bool

(** The Node ID of the License object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Instructions on how to implement the license *)
let implementation : (string option, t) Selection.t =
  Field.scalar "implementation" "String" Field.named Jsont.string

(** The lowercased SPDX ID of the license *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The limitations set by the license *)
let limitations (sel : ('a, Types.license_rule) Selection.t) :
    ('a option list, t) Selection.t =
  Field.obj "limitations" "LicenseRule" Field.(non_null (list named)) sel

(** The license full name specified by {{:https://spdx.org/licenses} https://spdx.org/licenses} *)
let name : (string, t) Selection.t =
  Field.scalar "name" "String" Field.(non_null named) Jsont.string

(** Customary short name if applicable (e.g, GPLv3) *)
let nickname : (string option, t) Selection.t =
  Field.scalar "nickname" "String" Field.named Jsont.string

(** The permissions set by the license *)
let permissions (sel : ('a, Types.license_rule) Selection.t) :
    ('a option list, t) Selection.t =
  Field.obj "permissions" "LicenseRule" Field.(non_null (list named)) sel

(** Whether the license is a pseudo-license placeholder (e.g., other, no-license) *)
let pseudo_license : (bool, t) Selection.t =
  Field.scalar "pseudoLicense" "Boolean" Field.(non_null named) Jsont.bool

(** Short identifier specified by {{:https://spdx.org/licenses} https://spdx.org/licenses} *)
let spdx_id : (string option, t) Selection.t =
  Field.scalar "spdxId" "String" Field.named Jsont.string

(** URL to the license on {{:https://choosealicense.com} https://choosealicense.com} *)
let url : (Types.uri option, t) Selection.t =
  Field.scalar "url" "URI" Field.named Uri.jsont

(** [lookup sel ids] is [sel] on the objects of type [License] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"License" sel ids
