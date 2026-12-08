(** The interface [RepositoryDiscussionCommentAuthor].

Represents an author of discussion comments in repositories. *)

open Graphql_select

type t = Types.repository_discussion_comment_author

(** Discussion comments this user has authored.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}
 {- [repository_id]: Filter discussion comments to only those in a specific repository.}
 {- [only_answers]: Filter discussion comments to only those that were marked as the answer}} *)
let repository_discussion_comments ?after ?before ?first ?last ?repository_id
    ?only_answers (sel : ('a, Types.discussion_comment_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "repositoryDiscussionComments" "DiscussionCommentConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
        Field.opt "repositoryId" "ID" Id.jsont repository_id;
        Field.opt "onlyAnswers" "Boolean" Jsont.bool only_answers;
      ]
    sel

(** [on_organization sel] is [sel] on the objects of type [Organization], and [None] on the others. *)
let on_organization (sel : ('a, Types.organization) Selection.t) :
    ('a option, t) Selection.t =
  Field.on "Organization" [ "Organization" ] sel

(** [on_user sel] is [sel] on the objects of type [User], and [None] on the others. *)
let on_user (sel : ('a, Types.user) Selection.t) : ('a option, t) Selection.t =
  Field.on "User" [ "User" ] sel
