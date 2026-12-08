(** The object type [RequiredStatusChecksParameters].

Choose which status checks must pass before the ref is updated. When enabled, commits must first be pushed to another ref where the checks pass. *)

open Graphql_select

type t = Types.required_status_checks_parameters

(** Allow repositories and branches to be created if a check would otherwise prohibit it. *)
let do_not_enforce_on_create : (bool, t) Selection.t =
  Field.scalar "doNotEnforceOnCreate" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** Status checks that are required. *)
let required_status_checks
    (sel : ('a, Types.status_check_configuration) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "requiredStatusChecks" "StatusCheckConfiguration"
    Field.(non_null (list (non_null named)))
    sel

(** Whether pull requests targeting a matching branch must be tested with the latest code. This setting will not take effect unless at least one status check is enabled. *)
let strict_required_status_checks_policy : (bool, t) Selection.t =
  Field.scalar "strictRequiredStatusChecksPolicy" "Boolean"
    Field.(non_null named)
    Jsont.bool
