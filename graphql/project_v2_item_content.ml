(** The union [ProjectV2ItemContent].

Types that can be inside Project Items. *)

open Graphql_select

type t = Types.project_v2_item_content

(** [on_draft_issue sel] is [sel] on the objects of type [DraftIssue], and [None] on the others. *)
let on_draft_issue (sel : ('a, Types.draft_issue) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "DraftIssue" [ "DraftIssue" ] sel

(** [on_issue sel] is [sel] on the objects of type [Issue], and [None] on the others. *)
let on_issue (sel : ('a, Types.issue) Selection.t) : ('a option, t) Selection.t
    =
  Field.on "Issue" [ "Issue" ] sel

(** [on_pull_request sel] is [sel] on the objects of type [PullRequest], and [None] on the others. *)
let on_pull_request (sel : ('a, Types.pull_request) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "PullRequest" [ "PullRequest" ] sel

(** [cases ~other ()] gives, for each object, the value of the case of its type, or [other] of its [__typename] for the types without a case, such as those added to the union since. *)
let cases ?(draft_issue : ('a, Types.draft_issue) Selection.t option)
    ?(issue : ('a, Types.issue) Selection.t option)
    ?(pull_request : ('a, Types.pull_request) Selection.t option)
    ~(other : string -> 'a) () : ('a, t) Selection.t =
  Field.cases ~other
    [
      Option.map (Field.case "DraftIssue" [ "DraftIssue" ]) draft_issue;
      Option.map (Field.case "Issue" [ "Issue" ]) issue;
      Option.map (Field.case "PullRequest" [ "PullRequest" ]) pull_request;
    ]
