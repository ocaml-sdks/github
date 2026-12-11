(** The object type [EnterpriseServerInstallation].

An Enterprise Server installation. *)

open Graphql_select

type t = Types.enterprise_server_installation

(** Identifies the date and time when the object was created. *)
let created_at : (Ptime.t, t) Selection.t =
  Field.scalar "createdAt" "DateTime" Field.(non_null named) Scalar.date_time

(** The customer name to which the Enterprise Server installation belongs. *)
let customer_name : (string, t) Selection.t =
  Field.scalar "customerName" "String" Field.(non_null named) Jsont.string

(** The host name of the Enterprise Server installation. *)
let host_name : (string, t) Selection.t =
  Field.scalar "hostName" "String" Field.(non_null named) Jsont.string

(** The Node ID of the EnterpriseServerInstallation object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** Whether or not the installation is connected to an Enterprise Server installation via GitHub Connect. *)
let is_connected : (bool, t) Selection.t =
  Field.scalar "isConnected" "Boolean" Field.(non_null named) Jsont.bool

(** Identifies the date and time when the object was last updated. *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** User accounts on this Enterprise Server installation.

{ul
 {- [order_by]: Ordering options for Enterprise Server user accounts returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let user_accounts ?order_by ?after ?before ?first ?last
    (sel : ('a, Types.enterprise_server_user_account_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "userAccounts" "EnterpriseServerUserAccountConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "EnterpriseServerUserAccountOrder" Input.jsont
          (order_by : Types.enterprise_server_user_account_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** User accounts uploads for the Enterprise Server installation.

{ul
 {- [order_by]: Ordering options for Enterprise Server user accounts uploads returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let user_accounts_uploads ?order_by ?after ?before ?first ?last
    (sel :
      ('a, Types.enterprise_server_user_accounts_upload_connection) Selection.t)
    : ('a, t) Selection.t =
  Field.obj "userAccountsUploads" "EnterpriseServerUserAccountsUploadConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "EnterpriseServerUserAccountsUploadOrder"
          Input.jsont
          (order_by : Types.enterprise_server_user_accounts_upload_order option);
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** [user_accounts] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for Enterprise Server user accounts returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_accounts_paged ?order_by ?after ?first
    (sel : ('a, Types.enterprise_server_user_account) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseServerInstallation"
    (fun after -> user_accounts ?order_by ?after ?first (Connection.page sel))
    after

(** [user_accounts_uploads] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for Enterprise Server user accounts uploads returned from the connection.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let user_accounts_uploads_paged ?order_by ?after ?first
    (sel : ('a, Types.enterprise_server_user_accounts_upload) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"EnterpriseServerInstallation"
    (fun after ->
      user_accounts_uploads ?order_by ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [EnterpriseServerInstallation] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"EnterpriseServerInstallation" sel ids
