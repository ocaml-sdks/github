(** The enum [DependencyGraphEcosystem].

The possible ecosystems of a dependency graph package.

{ul
 {- [`RUBYGEMS]: Ruby gems hosted at RubyGems.org}
 {- [`NPM]: JavaScript packages hosted at npmjs.com}
 {- [`PIP]: Python packages hosted at PyPI.org}
 {- [`MAVEN]: Java artifacts hosted at the Maven central repository}
 {- [`NUGET]: .NET packages hosted at the NuGet Gallery}
 {- [`COMPOSER]: PHP packages hosted at packagist.org}
 {- [`GO]: Go modules}
 {- [`ACTIONS]: GitHub Actions}
 {- [`RUST]: Rust crates}
 {- [`PUB]: Dart packages hosted at pub.dev}
 {- [`SWIFT]: Swift packages}} *)

type t = Types.dependency_graph_ecosystem

let to_string : t -> string = function
  | `RUBYGEMS -> "RUBYGEMS"
  | `NPM -> "NPM"
  | `PIP -> "PIP"
  | `MAVEN -> "MAVEN"
  | `NUGET -> "NUGET"
  | `COMPOSER -> "COMPOSER"
  | `GO -> "GO"
  | `ACTIONS -> "ACTIONS"
  | `RUST -> "RUST"
  | `PUB -> "PUB"
  | `SWIFT -> "SWIFT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "RUBYGEMS" -> `RUBYGEMS
  | "NPM" -> `NPM
  | "PIP" -> `PIP
  | "MAVEN" -> `MAVEN
  | "NUGET" -> `NUGET
  | "COMPOSER" -> `COMPOSER
  | "GO" -> `GO
  | "ACTIONS" -> `ACTIONS
  | "RUST" -> `RUST
  | "PUB" -> `PUB
  | "SWIFT" -> `SWIFT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DependencyGraphEcosystem" ~dec:of_string ~enc:to_string
         Jsont.string))
