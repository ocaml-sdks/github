module Event = Event

let signature ~secret body =
  "sha256=" ^ Openapi_runtime.Sha256.(to_hex (hmac ~key:secret body))

(* GitHub writes the digest in lower case; Sha256.equal compares in a time
   that does not depend on where the strings differ. *)
let verify ~secret ~signature:s body =
  Openapi_runtime.Sha256.equal (signature ~secret body)
    (String.lowercase_ascii s)

(* A form's value: '+' is a space, %XX a byte. *)
let unescape s =
  let b = Buffer.create (String.length s) in
  let hex c =
    match c with
    | '0' .. '9' -> Some (Char.code c - 48)
    | 'a' .. 'f' -> Some (Char.code c - 87)
    | 'A' .. 'F' -> Some (Char.code c - 55)
    | _ -> None
  in
  let n = String.length s in
  let rec go i =
    if i < n then
      match s.[i] with
      | '+' ->
          Buffer.add_char b ' ';
          go (i + 1)
      | '%' when i + 2 < n -> (
          match (hex s.[i + 1], hex s.[i + 2]) with
          | Some h, Some l ->
              Buffer.add_char b (Char.chr ((h * 16) + l));
              go (i + 3)
          | _ ->
              Buffer.add_char b '%';
              go (i + 1))
      | c ->
          Buffer.add_char b c;
          go (i + 1)
  in
  go 0;
  Buffer.contents b

let is_form content_type =
  let media =
    match String.index_opt content_type ';' with
    | Some i -> String.sub content_type 0 i
    | None -> content_type
  in
  String.lowercase_ascii (String.trim media)
  = "application/x-www-form-urlencoded"

let payload ?content_type body =
  match content_type with
  | Some ct when is_form ct -> (
      let fields = String.split_on_char '&' body in
      let field f =
        match String.index_opt f '=' with
        | Some i ->
            (String.sub f 0 i, String.sub f (i + 1) (String.length f - i - 1))
        | None -> (f, "")
      in
      match List.assoc_opt "payload" (List.map field fields) with
      | Some v -> Ok (unescape v)
      | None -> Error "a form without a payload field")
  | _ -> Ok body

let decode ~event ?content_type body =
  match payload ?content_type body with
  | Error e -> Error (Event.Not_json e)
  | Ok json -> Event.decode ~event json

let decode_only decoders ~event ?content_type body =
  match payload ?content_type body with
  | Error e -> Error (Event.Not_json e)
  | Ok json -> Event.decode_only decoders ~event json
