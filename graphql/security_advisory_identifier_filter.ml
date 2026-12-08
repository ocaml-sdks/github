(** The input object [SecurityAdvisoryIdentifierFilter].

An advisory identifier to filter results on. *)

open Graphql_select

type t = Types.security_advisory_identifier_filter

(** [make ()] is the input object with the fields given.

{ul
 {- [type_]: The identifier type.}
 {- [value]: The identifier string. Supports exact or partial matching.}} *)
let make ~type_ ~value () : t =
  Input.make
    [
      Input.field "type" Security_advisory_identifier_type.jsont type_;
      Input.field "value" Jsont.string value;
    ]
