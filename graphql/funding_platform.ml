(** The enum [FundingPlatform].

The possible funding platforms for repository funding links.

{ul
 {- [`GITHUB]: GitHub funding platform.}
 {- [`PATREON]: Patreon funding platform.}
 {- [`OPEN_COLLECTIVE]: Open Collective funding platform.}
 {- [`KO_FI]: Ko-fi funding platform.}
 {- [`TIDELIFT]: Tidelift funding platform.}
 {- [`COMMUNITY_BRIDGE]: Community Bridge funding platform.}
 {- [`LIBERAPAY]: Liberapay funding platform.}
 {- [`ISSUEHUNT]: IssueHunt funding platform.}
 {- [`LFX_CROWDFUNDING]: LFX Crowdfunding funding platform.}
 {- [`POLAR]: Polar funding platform.}
 {- [`BUY_ME_A_COFFEE]: Buy Me a Coffee funding platform.}
 {- [`THANKS_DEV]: thanks.dev funding platform.}
 {- [`CUSTOM]: Custom funding platform.}} *)

type t = Types.funding_platform

let to_string : t -> string = function
  | `GITHUB -> "GITHUB"
  | `PATREON -> "PATREON"
  | `OPEN_COLLECTIVE -> "OPEN_COLLECTIVE"
  | `KO_FI -> "KO_FI"
  | `TIDELIFT -> "TIDELIFT"
  | `COMMUNITY_BRIDGE -> "COMMUNITY_BRIDGE"
  | `LIBERAPAY -> "LIBERAPAY"
  | `ISSUEHUNT -> "ISSUEHUNT"
  | `LFX_CROWDFUNDING -> "LFX_CROWDFUNDING"
  | `POLAR -> "POLAR"
  | `BUY_ME_A_COFFEE -> "BUY_ME_A_COFFEE"
  | `THANKS_DEV -> "THANKS_DEV"
  | `CUSTOM -> "CUSTOM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "GITHUB" -> `GITHUB
  | "PATREON" -> `PATREON
  | "OPEN_COLLECTIVE" -> `OPEN_COLLECTIVE
  | "KO_FI" -> `KO_FI
  | "TIDELIFT" -> `TIDELIFT
  | "COMMUNITY_BRIDGE" -> `COMMUNITY_BRIDGE
  | "LIBERAPAY" -> `LIBERAPAY
  | "ISSUEHUNT" -> `ISSUEHUNT
  | "LFX_CROWDFUNDING" -> `LFX_CROWDFUNDING
  | "POLAR" -> `POLAR
  | "BUY_ME_A_COFFEE" -> `BUY_ME_A_COFFEE
  | "THANKS_DEV" -> `THANKS_DEV
  | "CUSTOM" -> `CUSTOM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"FundingPlatform" ~dec:of_string ~enc:to_string
         Jsont.string))
