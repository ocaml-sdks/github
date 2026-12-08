(** The interface [PackageOwner].

Represents an owner of a package. *)

open Graphql_select

type t = Types.package_owner

(** The Node ID of the PackageOwner object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of packages under the owner.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [names]: Find packages by their names.}
 {- [repository_id]: Find packages in a repository by ID.}
 {- [package_type]: Filter registry package by type.}
 {- [order_by]: Ordering of the returned packages.}} *)
let packages ?after ?before ?first ?last ?names ?repository_id ?package_type
    ?order_by (sel : ('a, Types.package_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "packages" "PackageConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "names" "[String]" (Jsont.list Jsont.string) names;
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "packageType" "PackageType" Package_type.jsont package_type;
        Field.opt "orderBy" "PackageOrder" Input.jsont
          (order_by : Types.package_order option);
      ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_repository sel] is [sel] on the objects of type [Repository], and [None] on the others. *)
let on_repository (sel : ('a, Types.repository) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Repository" [ "Repository" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
