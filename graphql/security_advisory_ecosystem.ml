(** The enum [SecurityAdvisoryEcosystem].

The possible ecosystems of a security vulnerability's package.

{ul
 {- [`COMPOSER]: PHP packages hosted at packagist.org}
 {- [`ERLANG]: Erlang/Elixir packages hosted at hex.pm}
 {- [`ACTIONS]: GitHub Actions}
 {- [`GO]: Go modules}
 {- [`MAVEN]: Java artifacts hosted at the Maven central repository}
 {- [`NPM]: JavaScript packages hosted at npmjs.com}
 {- [`NUGET]: .NET packages hosted at the NuGet Gallery}
 {- [`PIP]: Python packages hosted at PyPI.org}
 {- [`PUB]: Dart packages hosted at pub.dev}
 {- [`RUBYGEMS]: Ruby gems hosted at RubyGems.org}
 {- [`RUST]: Rust crates}
 {- [`SWIFT]: Swift packages}} *)

type t = Types.security_advisory_ecosystem

let to_string : t -> string = function
  | `COMPOSER -> "COMPOSER"
  | `ERLANG -> "ERLANG"
  | `ACTIONS -> "ACTIONS"
  | `GO -> "GO"
  | `MAVEN -> "MAVEN"
  | `NPM -> "NPM"
  | `NUGET -> "NUGET"
  | `PIP -> "PIP"
  | `PUB -> "PUB"
  | `RUBYGEMS -> "RUBYGEMS"
  | `RUST -> "RUST"
  | `SWIFT -> "SWIFT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "COMPOSER" -> `COMPOSER
  | "ERLANG" -> `ERLANG
  | "ACTIONS" -> `ACTIONS
  | "GO" -> `GO
  | "MAVEN" -> `MAVEN
  | "NPM" -> `NPM
  | "NUGET" -> `NUGET
  | "PIP" -> `PIP
  | "PUB" -> `PUB
  | "RUBYGEMS" -> `RUBYGEMS
  | "RUST" -> `RUST
  | "SWIFT" -> `SWIFT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SecurityAdvisoryEcosystem" ~dec:of_string ~enc:to_string
         Jsont.string))
