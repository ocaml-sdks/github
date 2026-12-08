(** The interface [SubscribableThread].

Entities that can be subscribed to for web and email notifications. *)

open Graphql_select

type t = Types.subscribable_thread

(** The Node ID of the SubscribableThread object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Identifies the viewer's thread subscription form action. *)
let viewer_thread_subscription_form_action :
    (Types.thread_subscription_form_action option, t) Selection.t =
  Field.scalar "viewerThreadSubscriptionFormAction"
    "ThreadSubscriptionFormAction" Field.named
    Thread_subscription_form_action.jsont

(** Identifies the viewer's thread subscription status. *)
let viewer_thread_subscription_status :
    (Types.thread_subscription_state option, t) Selection.t =
  Field.scalar "viewerThreadSubscriptionStatus" "ThreadSubscriptionState"
    Field.named Thread_subscription_state.jsont

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel
