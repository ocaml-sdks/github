(** The enum [SocialAccountProvider].

Software or company that hosts social media accounts.

{ul
 {- [`GENERIC]: Catch-all for social media providers that do not yet have specific handling.}
 {- [`FACEBOOK]: Social media and networking website.}
 {- [`HOMETOWN]: Fork of Mastodon with a greater focus on local posting.}
 {- [`INSTAGRAM]: Social media website with a focus on photo and video sharing.}
 {- [`LINKEDIN]: Professional networking website.}
 {- [`MASTODON]: Open-source federated microblogging service.}
 {- [`REDDIT]: Social news aggregation and discussion website.}
 {- [`THREADS]: Microblogging social platform.}
 {- [`TWITCH]: Live-streaming service.}
 {- [`TWITTER]: Microblogging website.}
 {- [`YOUTUBE]: Online video platform.}
 {- [`BLUESKY]: Decentralized microblogging social platform.}
 {- [`NPM]: JavaScript package registry.}} *)

type t = Types.social_account_provider

let to_string : t -> string = function
  | `GENERIC -> "GENERIC"
  | `FACEBOOK -> "FACEBOOK"
  | `HOMETOWN -> "HOMETOWN"
  | `INSTAGRAM -> "INSTAGRAM"
  | `LINKEDIN -> "LINKEDIN"
  | `MASTODON -> "MASTODON"
  | `REDDIT -> "REDDIT"
  | `THREADS -> "THREADS"
  | `TWITCH -> "TWITCH"
  | `TWITTER -> "TWITTER"
  | `YOUTUBE -> "YOUTUBE"
  | `BLUESKY -> "BLUESKY"
  | `NPM -> "NPM"
  | `Unknown s -> s

let of_string : string -> t = function
  | "GENERIC" -> `GENERIC
  | "FACEBOOK" -> `FACEBOOK
  | "HOMETOWN" -> `HOMETOWN
  | "INSTAGRAM" -> `INSTAGRAM
  | "LINKEDIN" -> `LINKEDIN
  | "MASTODON" -> `MASTODON
  | "REDDIT" -> `REDDIT
  | "THREADS" -> `THREADS
  | "TWITCH" -> `TWITCH
  | "TWITTER" -> `TWITTER
  | "YOUTUBE" -> `YOUTUBE
  | "BLUESKY" -> `BLUESKY
  | "NPM" -> `NPM
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SocialAccountProvider" ~dec:of_string ~enc:to_string
         Jsont.string))
