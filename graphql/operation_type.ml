(** The enum [OperationType].

The corresponding operation type for the action

{ul
 {- [`ACCESS]: An existing resource was accessed}
 {- [`AUTHENTICATION]: A resource performed an authentication event}
 {- [`CREATE]: A new resource was created}
 {- [`MODIFY]: An existing resource was modified}
 {- [`REMOVE]: An existing resource was removed}
 {- [`RESTORE]: An existing resource was restored}
 {- [`TRANSFER]: An existing resource was transferred between multiple resources}} *)

type t = Types.operation_type

let to_string : t -> string = function
  | `ACCESS -> "ACCESS"
  | `AUTHENTICATION -> "AUTHENTICATION"
  | `CREATE -> "CREATE"
  | `MODIFY -> "MODIFY"
  | `REMOVE -> "REMOVE"
  | `RESTORE -> "RESTORE"
  | `TRANSFER -> "TRANSFER"
  | `Unknown s -> s

let of_string : string -> t = function
  | "ACCESS" -> `ACCESS
  | "AUTHENTICATION" -> `AUTHENTICATION
  | "CREATE" -> `CREATE
  | "MODIFY" -> `MODIFY
  | "REMOVE" -> `REMOVE
  | "RESTORE" -> `RESTORE
  | "TRANSFER" -> `TRANSFER
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OperationType" ~dec:of_string ~enc:to_string
         Jsont.string))
