(** The object type [SocialAccount].

Social media profile associated with a user. *)

open Graphql_select

type t = Types.social_account

(** Name of the social media account as it appears on the profile. *)
let display_name : (string, t) Selection.t =
  Field.scalar "displayName" "String" Field.(non_null named) Jsont.string

(** Software or company that hosts the social media account. *)
let provider : (Types.social_account_provider, t) Selection.t =
  Field.scalar "provider" "SocialAccountProvider"
    Field.(non_null named)
    Social_account_provider.jsont

(** URL of the social media account. *)
let url : (Types.uri, t) Selection.t =
  Field.scalar "url" "URI" Field.(non_null named) Uri.jsont
