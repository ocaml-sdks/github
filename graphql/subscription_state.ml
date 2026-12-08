(** The enum [SubscriptionState].

The possible states of a subscription.

{ul
 {- [`UNSUBSCRIBED]: The User is only notified when participating or \@mentioned.}
 {- [`SUBSCRIBED]: The User is notified of all conversations.}
 {- [`IGNORED]: The User is never notified.}} *)

type t = Types.subscription_state

let to_string : t -> string = function
  | `UNSUBSCRIBED -> "UNSUBSCRIBED"
  | `SUBSCRIBED -> "SUBSCRIBED"
  | `IGNORED -> "IGNORED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UNSUBSCRIBED" -> `UNSUBSCRIBED
  | "SUBSCRIBED" -> `SUBSCRIBED
  | "IGNORED" -> `IGNORED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"SubscriptionState" ~dec:of_string ~enc:to_string
         Jsont.string))
