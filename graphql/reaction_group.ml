(** The object type [ReactionGroup].

A group of emoji reactions to a particular piece of content. *)

open Graphql_select

type t = Types.reaction_group

(** Identifies the emoji reaction. *)
let content : (Types.reaction_content, t) Selection.t =
  Field.scalar "content" "ReactionContent"
    Field.(non_null named)
    Reaction_content.jsont

(** Identifies when the reaction was created. *)
let created_at : (Ptime.t option, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.named Scalar.date_time

(** Reactors to the reaction subject with the emotion represented by this reaction group.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let reactors ?after ?before ?first ?last
    (sel : ('a, Types.reactor_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "reactors" "ReactorConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** The subject that was reacted to. *)
let subject (sel : ('a, Types.reactable) Selection.t) : ('a, t) Selection.t =
  Field.obj "subject" "Reactable" Field.(non_null named) sel

include (
  struct
    let users ?after ?before ?first ?last
        (sel : ('a, Types.reacting_user_connection) Selection.t) :
        ('a, t) Selection.t =
      Field.obj "users" "ReactingUserConnection"
        Field.(non_null named)
        ~args:
          [
            Field.opt "after" "String" Jsont.string after;
            Field.opt "before" "String" Jsont.string before;
            Field.opt "first" "Int" Scalar.small_int first;
            Field.opt "last" "Int" Scalar.small_int last;
          ]
        sel
  end :
    sig
      val users :
        ?after:string ->
        ?before:string ->
        ?first:int ->
        ?last:int ->
        ('a, Types.reacting_user_connection) Selection.t ->
        ('a, t) Selection.t
      [@@ocaml.deprecated
        "Reactors can now be mannequins, bots, and organizations. Use the \
         `reactors` field instead. Removal on 2021-10-01 UTC."]
      (** Users who have reacted to the reaction subject with the emotion represented by this reaction group

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
    end)

(** Whether or not the authenticated user has left a reaction on the subject. *)
let viewer_has_reacted : (bool, t) Selection.t =
  Field.scalar "viewerHasReacted" "Boolean" Field.(non_null named) Jsont.bool
