(** The input object [RepositoryMigrationOrder].

Ordering options for repository migrations. *)

open Graphql_select

type t = Types.repository_migration_order

(** [make ()] is the input object with the fields given.

{ul
 {- [field]: The field to order repository migrations by.}
 {- [direction]: The ordering direction.}} *)
let make ~field ~direction () : t =
  Input.make
    [
      Input.field "field" Repository_migration_order_field.jsont field;
      Input.field "direction" Repository_migration_order_direction.jsont
        direction;
    ]
