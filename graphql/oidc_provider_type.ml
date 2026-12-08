(** The enum [OIDCProviderType].

The OIDC identity provider type

{ul
 {- [`AAD]: Azure Active Directory}} *)

type t = Types.oidc_provider_type

let to_string : t -> string = function `AAD -> "AAD" | `Unknown s -> s
let of_string : string -> t = function "AAD" -> `AAD | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OIDCProviderType" ~dec:of_string ~enc:to_string
         Jsont.string))
