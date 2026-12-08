(** The enum [DismissReason].

The possible reasons that a Dependabot alert was dismissed.

{ul
 {- [`FIX_STARTED]: A fix has already been started}
 {- [`NO_BANDWIDTH]: No bandwidth to fix this}
 {- [`TOLERABLE_RISK]: Risk is tolerable to this project}
 {- [`INACCURATE]: This alert is inaccurate or incorrect}
 {- [`NOT_USED]: Vulnerable code is not actually used}} *)

type t = Types.dismiss_reason

let to_string : t -> string = function
  | `FIX_STARTED -> "FIX_STARTED"
  | `NO_BANDWIDTH -> "NO_BANDWIDTH"
  | `TOLERABLE_RISK -> "TOLERABLE_RISK"
  | `INACCURATE -> "INACCURATE"
  | `NOT_USED -> "NOT_USED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "FIX_STARTED" -> `FIX_STARTED
  | "NO_BANDWIDTH" -> `NO_BANDWIDTH
  | "TOLERABLE_RISK" -> `TOLERABLE_RISK
  | "INACCURATE" -> `INACCURATE
  | "NOT_USED" -> `NOT_USED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"DismissReason" ~dec:of_string ~enc:to_string
         Jsont.string))
