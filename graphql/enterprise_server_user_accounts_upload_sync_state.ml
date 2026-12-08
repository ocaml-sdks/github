(** The enum [EnterpriseServerUserAccountsUploadSyncState].

Synchronization state of the Enterprise Server user accounts upload

{ul
 {- [`PENDING]: The synchronization of the upload is pending.}
 {- [`SUCCESS]: The synchronization of the upload succeeded.}
 {- [`FAILURE]: The synchronization of the upload failed.}} *)

type t = Types.enterprise_server_user_accounts_upload_sync_state

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `SUCCESS -> "SUCCESS"
  | `FAILURE -> "FAILURE"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "SUCCESS" -> `SUCCESS
  | "FAILURE" -> `FAILURE
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"EnterpriseServerUserAccountsUploadSyncState"
         ~dec:of_string ~enc:to_string Jsont.string))
