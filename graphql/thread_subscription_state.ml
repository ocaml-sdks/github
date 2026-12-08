(** The enum [ThreadSubscriptionState].

The possible states of a subscription.

{ul
 {- [`UNAVAILABLE]: The subscription status is currently unavailable.}
 {- [`DISABLED]: The subscription status is currently disabled.}
 {- [`IGNORING_LIST]: The User is never notified because they are ignoring the list}
 {- [`SUBSCRIBED_TO_THREAD_EVENTS]: The User is notified because they chose custom settings for this thread.}
 {- [`IGNORING_THREAD]: The User is never notified because they are ignoring the thread}
 {- [`SUBSCRIBED_TO_LIST]: The User is notified becuase they are watching the list}
 {- [`SUBSCRIBED_TO_THREAD_TYPE]: The User is notified because they chose custom settings for this thread.}
 {- [`SUBSCRIBED_TO_THREAD]: The User is notified because they are subscribed to the thread}
 {- [`NONE]: The User is not recieving notifications from this thread}} *)

type t = Types.thread_subscription_state

let to_string : t -> string = function
  | `UNAVAILABLE -> "UNAVAILABLE"
  | `DISABLED -> "DISABLED"
  | `IGNORING_LIST -> "IGNORING_LIST"
  | `SUBSCRIBED_TO_THREAD_EVENTS -> "SUBSCRIBED_TO_THREAD_EVENTS"
  | `IGNORING_THREAD -> "IGNORING_THREAD"
  | `SUBSCRIBED_TO_LIST -> "SUBSCRIBED_TO_LIST"
  | `SUBSCRIBED_TO_THREAD_TYPE -> "SUBSCRIBED_TO_THREAD_TYPE"
  | `SUBSCRIBED_TO_THREAD -> "SUBSCRIBED_TO_THREAD"
  | `NONE -> "NONE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "UNAVAILABLE" -> `UNAVAILABLE
  | "DISABLED" -> `DISABLED
  | "IGNORING_LIST" -> `IGNORING_LIST
  | "SUBSCRIBED_TO_THREAD_EVENTS" -> `SUBSCRIBED_TO_THREAD_EVENTS
  | "IGNORING_THREAD" -> `IGNORING_THREAD
  | "SUBSCRIBED_TO_LIST" -> `SUBSCRIBED_TO_LIST
  | "SUBSCRIBED_TO_THREAD_TYPE" -> `SUBSCRIBED_TO_THREAD_TYPE
  | "SUBSCRIBED_TO_THREAD" -> `SUBSCRIBED_TO_THREAD
  | "NONE" -> `NONE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ThreadSubscriptionState" ~dec:of_string ~enc:to_string
         Jsont.string))
