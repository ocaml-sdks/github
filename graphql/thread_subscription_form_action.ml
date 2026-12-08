(** The enum [ThreadSubscriptionFormAction].

The possible states of a thread subscription form action

{ul
 {- [`NONE]: The User cannot subscribe or unsubscribe to the thread}
 {- [`SUBSCRIBE]: The User can subscribe to the thread}
 {- [`UNSUBSCRIBE]: The User can unsubscribe to the thread}} *)

type t = Types.thread_subscription_form_action

let to_string : t -> string = function
  | `NONE -> "NONE"
  | `SUBSCRIBE -> "SUBSCRIBE"
  | `UNSUBSCRIBE -> "UNSUBSCRIBE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NONE" -> `NONE
  | "SUBSCRIBE" -> `SUBSCRIBE
  | "UNSUBSCRIBE" -> `UNSUBSCRIBE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ThreadSubscriptionFormAction" ~dec:of_string
         ~enc:to_string Jsont.string))
