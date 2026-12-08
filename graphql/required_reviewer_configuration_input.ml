(** The input object [RequiredReviewerConfigurationInput].

A reviewing team, and file patterns describing which files they must approve changes to. *)

open Graphql_select

type t = Types.required_reviewer_configuration_input

(** [make ()] is the input object with the fields given.

{ul
 {- [file_patterns]: Array of file patterns. Pull requests which change matching files must be approved by the specified team. File patterns use fnmatch syntax.}
 {- [minimum_approvals]: Minimum number of approvals required from the specified team. If set to zero, the team will be added to the pull request but approval is optional.}
 {- [reviewer_id]: Node ID of the team which must review changes to matching files.}} *)
let make ~file_patterns ~minimum_approvals ~reviewer_id () : t =
  Input.make
    [
      Input.field "filePatterns" (Jsont.list Jsont.string) file_patterns;
      Input.field "minimumApprovals" Scalar.small_int minimum_approvals;
      Input.field "reviewerId" Id.jsont reviewer_id;
    ]
