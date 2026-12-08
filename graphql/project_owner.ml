(** The interface [ProjectOwner].

Represents an owner of a Project. *)

open Graphql_select

type t = Types.project_owner

include (
  struct
    let id : (t Id.t, t) Selection.t =
      Field.scalar "id" "ID" Field.(non_null named) Id.jsont
  end :
    sig
      val id : (t Id.t, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The Node ID of the ProjectOwner object *)
    end)

include (
  struct
    let project ~number (sel : ('a, Types.project) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "project" "Project" Field.named
        ~args:[ Field.arg "number" "Int!" Scalar.small_int number ]
        sel
  end :
    sig
      val project :
        number:int ->
        ('a, Types.project) Selection.t ->
        ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Find project by number.

{ul
 {- [number]: The project number to find.}} *)
    end)

include (
  struct
    let projects ?order_by ?search ?states ?after ?before ?first ?last
        (sel : ('a, Types.project_connection) Selection.t) : ('a, t) Selection.t
        =
      Field.obj "projects" "ProjectConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "orderBy" "ProjectOrder" Input.jsont
              (order_by : Types.project_order option);
            Field.opt "search" "String" Jsont.string search;
            Field.opt "states" "[ProjectState!]"
              (Jsont.list Project_state.jsont)
              states;
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val projects :
        ?order_by:Types.project_order ->
        ?search:string ->
        ?states:Types.project_state list ->
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.project_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** A list of projects under the owner.

{ul
 {- [order_by]: Ordering options for projects returned from the connection}
 {- [search]: Query to search projects by, currently only searching by name.}
 {- [states]: A list of states to filter the projects by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

include (
  struct
    let projects_resource_path : (Types.uri, t) Selection.t =
      Field.scalar "projectsResourcePath" "URI" Field.(non_null named) Uri.jsont
  end :
    sig
      val projects_resource_path : (Types.uri, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The HTTP path listing owners projects *)
    end)

include (
  struct
    let projects_url : (Types.uri, t) Selection.t =
      Field.scalar "projectsUrl" "URI" Field.(non_null named) Uri.jsont
  end :
    sig
      val projects_url : (Types.uri, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** The HTTP URL listing owners projects *)
    end)

include (
  struct
    let viewer_can_create_projects : (bool, t) Selection.t =
      Field.scalar "viewerCanCreateProjects" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val viewer_can_create_projects : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Projects (classic) is being deprecated in favor of the new Projects \
         experience, see: \
         https://github.blog/changelog/2024-05-23-sunset-notice-projects-classic/. \
         Removal on 2025-04-01 UTC."]
      (** Can the current viewer create new projects on this owner. *)
    end)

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
