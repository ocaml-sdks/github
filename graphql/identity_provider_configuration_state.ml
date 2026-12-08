(** The enum [IdentityProviderConfigurationState].

The possible states in which authentication can be configured with an identity provider.

{ul
 {- [`ENFORCED]: Authentication with an identity provider is configured and enforced.}
 {- [`CONFIGURED]: Authentication with an identity provider is configured but not enforced.}
 {- [`UNCONFIGURED]: Authentication with an identity provider is not configured.}} *)

type t = Types.identity_provider_configuration_state

let to_string : t -> string = function
  | `ENFORCED -> "ENFORCED"
  | `CONFIGURED -> "CONFIGURED"
  | `UNCONFIGURED -> "UNCONFIGURED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ENFORCED" -> `ENFORCED
  | "CONFIGURED" -> `CONFIGURED
  | "UNCONFIGURED" -> `UNCONFIGURED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"IdentityProviderConfigurationState" ~dec:of_string
         ~enc:to_string Jsont.string))
