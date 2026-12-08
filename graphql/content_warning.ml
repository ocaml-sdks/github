(** The object type [ContentWarning].

The content warning for a repository *)

open Graphql_select

type t = Types.content_warning

(** The content warning' category. E.g. 'mis_dis_information' *)
let category : (string, t) Selection.t =
  Field.scalar "category" "String" Field.(non_null named) Jsont.string

(** The content warning's custom sub category text. E.g. 'dangerous stuff.' *)
let custom_sub_category : (string option, t) Selection.t =
  Field.scalar "customSubCategory" "String" Field.named Jsont.string

(** The content warning's sub category. E.g. 'medical_scientific' *)
let sub_category : (string option, t) Selection.t =
  Field.scalar "subCategory" "String" Field.named Jsont.string

(** The content warning's sub title. E.g. 'The information contained in this page has not been verified.' *)
let sub_title : (string option, t) Selection.t =
  Field.scalar "subTitle" "String" Field.named Jsont.string

(** The content warning's title. E.g. 'This page may contain false or misleading information.' *)
let title : (string, t) Selection.t =
  Field.scalar "title" "String" Field.(non_null named) Jsont.string

(** The type of content warning. E.g. 'interstitial' *)
let type_ : (string, t) Selection.t =
  Field.scalar "type" "String" Field.(non_null named) Jsont.string
