(* github-gen SPEC OUTDIR: the library github_api, GitHub's REST API, from
   its OpenAPI description (gen/spec/api.github.com.json). *)

open Openapi_gen

(* GitHub publishes one description per API version, and a client must ask
   for the version its types were generated from. *)
let version = "2026-03-10"

(* The integers that may be beyond 2^30, which an int does not hold with
   wasm_of_ocaml (31 bits) or js_of_ocaml (32): ids (already beyond 2^30),
   Unix times, sizes in bytes and durations in milliseconds, and the
   integer values of custom fields. The others are ints: counts, numbers of
   issues and pull requests, lines, pages, sizes in KB, as go-github's. *)
let int64_name n =
  n = "id"
  || String.ends_with ~suffix:"_id" n
  || String.ends_with ~suffix:"_ids" n
  || List.mem n [ "since"; "in_reply_to"; "resolved_by"; "runners"; "pushed_at"; "reset"; "week"; "w"; "value"; "maximum"; "minimum" ]
  || String.ends_with ~suffix:"_ms" n
  || String.ends_with ~suffix:"bytes" n
  || String.ends_with ~suffix:"_size" n

let profile =
  {
    Profile.default with
    api = "GitHub's REST API";
    spec = Printf.sprintf "GitHub's OpenAPI description (version %s)" version;
    generator = "github-gen";
    env = Some "GITHUB";
    (* Integers are int64s unless they are small by nature. *)
    integer = `Int64;
    small_integer = (fun n -> not (int64_name n));
    (* GitHub's rules (its 403 rate limits, at least a minute after a
       secondary limit without Retry-After), and GraphQL's rate limits too
       (a 200 with errors): the same client sends GraphQL queries. *)
    retry_rules = Some "{ Retry.github_rules with classify = Retry.graphql_rate_limits Retry.github_rules.classify }";
    (* A few requests at once, mutations one at a time and a second
       apart, as GitHub asks. *)
    pacing = Some "Pacing.make ~max_concurrent:4 ~max_concurrent_mutations:1 ~mutation_interval:1. ()";
    (* As GitHub recommends: its media type and the API version.
       Credentials and an operation's headers win. *)
    client_headers = [ ("accept", "application/vnd.github+json"); ("x-github-api-version", version) ];
  }

let rec mkdir_p d =
  if not (Sys.file_exists d) then (
    mkdir_p (Filename.dirname d);
    Sys.mkdir d 0o755)

let () =
  match Sys.argv with
  | [| _; spec; outdir |] ->
      let spec = Library.prepare (Yojson.Safe.from_file spec) in
      let r = Library.generate ~public_name:"github-api" ~profile ~spec ~library:"github_api" () in
      mkdir_p outdir;
      List.iter
        (fun (f, s) -> Out_channel.with_open_bin (Filename.concat outdir f) (fun oc -> output_string oc s))
        r.files;
      List.iter
        (fun (f, (s : Normalise.skipped)) ->
          Printf.printf "  skipped %s.%s (%s %s): %s\n" f s.sk_fn s.sk_meth s.sk_path s.reason)
        r.skipped;
      Printf.printf "%d groups, %d operations (%d skipped), %d schemas in %d units\n" r.groups r.operations
        (List.length r.skipped) r.schemas r.units;
      if r.skipped <> [] then exit 1
  | _ ->
      prerr_endline "usage: github-gen SPEC OUTDIR";
      exit 2
