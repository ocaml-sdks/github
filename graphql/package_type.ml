(** The enum [PackageType].

The possible types of a package.

{ul
 {- [`NPM]: An npm package.}
 {- [`RUBYGEMS]: A rubygems package.}
 {- [`MAVEN]: A maven package.}
 {- [`DOCKER]: A docker image.}
 {- [`DEBIAN]: A debian package.}
 {- [`NUGET]: A nuget package.}
 {- [`PYPI]: A python package.}} *)

type t = Types.package_type

let to_string : t -> string = function
  | `NPM -> "NPM"
  | `RUBYGEMS -> "RUBYGEMS"
  | `MAVEN -> "MAVEN"
  | `DOCKER -> "DOCKER"
  | `DEBIAN -> "DEBIAN"
  | `NUGET -> "NUGET"
  | `PYPI -> "PYPI"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NPM" -> `NPM
  | "RUBYGEMS" -> `RUBYGEMS
  | "MAVEN" -> `MAVEN
  | "DOCKER" -> `DOCKER
  | "DEBIAN" -> `DEBIAN
  | "NUGET" -> `NUGET
  | "PYPI" -> `PYPI
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"PackageType" ~dec:of_string ~enc:to_string Jsont.string))
