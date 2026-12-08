(** The object type [EnterpriseBillingInfo].

Enterprise billing information visible to enterprise billing managers and owners. *)

open Graphql_select

type t = Types.enterprise_billing_info

(** The number of licenseable users/emails across the enterprise. *)
let all_licensable_users_count : (int, t) Selection.t =
  Field.scalar "allLicensableUsersCount" "Int"
    Field.(non_null named)
    Scalar.small_int

include (
  struct
    let asset_packs : (int, t) Selection.t =
      Field.scalar "assetPacks" "Int" Field.(non_null named) Scalar.small_int
  end :
    sig
      val asset_packs : (int, t) Selection.t
      [@@ocaml.deprecated "LFS data packs have been removed. Always returns 0."]
      (** The number of data packs used by all organizations owned by the enterprise. Data packs are deprecated, always returns 0. *)
    end)

include (
  struct
    let bandwidth_quota : (float, t) Selection.t =
      Field.scalar "bandwidthQuota" "Float" Field.(non_null named) Jsont.number
  end :
    sig
      val bandwidth_quota : (float, t) Selection.t
      [@@ocaml.deprecated
        "Quotas based on LFS data packs have been removed. May return 0."]
      (** The bandwidth quota in GB for all organizations owned by the enterprise. May return 0 while deprecation in progress. *)
    end)

include (
  struct
    let bandwidth_usage : (float, t) Selection.t =
      Field.scalar "bandwidthUsage" "Float" Field.(non_null named) Jsont.number
  end :
    sig
      val bandwidth_usage : (float, t) Selection.t
      [@@ocaml.deprecated
        "LFS bandwidth usage is now reported through the REST API. May return \
         0."]
      (** The bandwidth usage in GB for all organizations owned by the enterprise. May return 0 while deprecation in progress. *)
    end)

include (
  struct
    let bandwidth_usage_percentage : (int, t) Selection.t =
      Field.scalar "bandwidthUsagePercentage" "Int"
        Field.(non_null named)
        Scalar.small_int
  end :
    sig
      val bandwidth_usage_percentage : (int, t) Selection.t
      [@@ocaml.deprecated
        "Quotas based on LFS data packs have been removed. May return 0."]
      (** The bandwidth usage as a percentage of the bandwidth quota. May return 0 while deprecation in progress. *)
    end)

(** The storage quota in GB for all organizations owned by the enterprise. *)
let storage_quota : (float, t) Selection.t =
  Field.scalar "storageQuota" "Float" Field.(non_null named) Jsont.number

(** The storage usage in GB for all organizations owned by the enterprise. *)
let storage_usage : (float, t) Selection.t =
  Field.scalar "storageUsage" "Float" Field.(non_null named) Jsont.number

(** The storage usage as a percentage of the storage quota. *)
let storage_usage_percentage : (int, t) Selection.t =
  Field.scalar "storageUsagePercentage" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The number of available licenses across all owned organizations based on the unique number of billable users. *)
let total_available_licenses : (int, t) Selection.t =
  Field.scalar "totalAvailableLicenses" "Int"
    Field.(non_null named)
    Scalar.small_int

(** The total number of licenses allocated. *)
let total_licenses : (int, t) Selection.t =
  Field.scalar "totalLicenses" "Int" Field.(non_null named) Scalar.small_int
