(** The interface [RepositoryDiscussionAuthor].

Represents an author of discussions in repositories. *)

open Graphql_select

type t = Types.repository_discussion_author

(** Discussions this user has started.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [order_by]: Ordering options for discussions returned from the connection.}
 {- [repository_id]: Filter discussions to only those in a specific repository.}
 {- [answered]: Filter discussions to only those that have been answered or not. Defaults to including both answered and unanswered discussions.}
 {- [states]: A list of states to filter the discussions by.}} *)
let repository_discussions ?after ?before ?first ?last ?order_by ?repository_id
    ?answered ?states (sel : ('a, Types.discussion_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "repositoryDiscussions" "DiscussionConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "orderBy" "DiscussionOrder" Input.jsont
          (order_by : Types.discussion_order option);
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "answered" "Boolean" Jsont.bool answered;
        Field.opt "states" "[DiscussionState!]"
          (Jsont.list Discussion_state.jsont)
          states;
      ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
