(** The enum [RepositoryMigrationOrderField].

Properties by which repository migrations can be ordered.

{ul
 {- [`CREATED_AT]: Order mannequins why when they were created.}} *)

type t = Types.repository_migration_order_field

let to_string : t -> string = function
  | `CREATED_AT -> "CREATED_AT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "CREATED_AT" -> `CREATED_AT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"RepositoryMigrationOrderField" ~dec:of_string
         ~enc:to_string Jsont.string))
