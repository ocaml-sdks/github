(** The object type [EnterpriseCopilotCodeReviewPolicy].

The enterprise's configured Copilot code review policy, not a user's effective policy. *)

open Graphql_select

type t = Types.enterprise_copilot_code_review_policy

(** The configured policy. Null if the enterprise has not configured a policy. *)
let policy_state :
    (Types.enterprise_copilot_code_review_policy_state option, t) Selection.t =
  Field.scalar "policyState" "EnterpriseCopilotCodeReviewPolicyState"
    Field.named Enterprise_copilot_code_review_policy_state.jsont
