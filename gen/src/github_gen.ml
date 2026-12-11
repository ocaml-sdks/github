(* github-gen SPEC OVERRIDES OUTDIR WEBHOOKS_DIR: the library github_api,
   GitHub's REST API, from its OpenAPI description
   (gen/spec/api.github.com.json) with corrections (gen/overrides.json),
   with the payloads of its webhooks, and the module Event of the library
   github_webhooks, which tells the webhooks' events apart. *)

open Openapi_gen

(* GitHub publishes one description per API version, and a client must ask
   for the version its types were generated from. *)
let version = "2026-03-10"

(* The integers that may be beyond 2^30, which an int does not hold with
   wasm_of_ocaml (31 bits) or js_of_ocaml (32): ids (already beyond 2^30),
   Unix times (the [created_at] of a push event's repository), sizes in
   bytes or KB, durations in milliseconds, amounts in cents, and the
   integer values of custom fields. The others are ints: counts, numbers of
   issues and pull requests, lines, pages. graphql-gen's github profile has
   the same rule for GraphQL's fields. *)
let int64_name n =
  let contains sub =
    let k = String.length sub and m = String.length n in
    let rec go i = i + k <= m && (String.sub n i k = sub || go (i + 1)) in
    go 0
  in
  n = "id"
  || String.ends_with ~suffix:"_id" n
  || contains "_ids"
  || List.mem n
       [
         "since";
         "in_reply_to";
         "resolved_by";
         "runners";
         "reset";
         "week";
         "w";
         "value";
         "maximum";
         "minimum";
         "size";
         "disk_usage";
       ]
  || String.ends_with ~suffix:"_at" n
  || String.ends_with ~suffix:"_ms" n
  || String.ends_with ~suffix:"bytes" n
  || String.ends_with ~suffix:"_size" n
  || String.ends_with ~suffix:"_in_cents" n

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
    retry_rules =
      Some
        "{ Retry.github_rules with classify = Retry.graphql_rate_limits \
         Retry.github_rules.classify }";
    (* A few requests at once, mutations one at a time and a second
       apart, as GitHub asks. *)
    pacing =
      Some
        "Pacing.make ~max_concurrent:4 ~max_concurrent_mutations:1 \
         ~mutation_interval:1. ()";
    (* As GitHub recommends: its media type and the API version.
       Credentials and an operation's headers win. *)
    client_headers =
      [
        ("accept", "application/vnd.github+json");
        ("x-github-api-version", version);
      ];
  }

let rec mkdir_p d =
  if not (Sys.file_exists d) then (
    mkdir_p (Filename.dirname d);
    Sys.mkdir d 0o755)

let () =
  match Sys.argv with
  | [| _; spec; overrides; outdir; webhooks_dir |] ->
      let spec = Library.prepare ~overrides (Yojson.Safe.from_file spec) in
      let webhooks = Webhooks.of_spec spec in
      let r =
        Library.generate ~public_name:"github-api"
          ~extra:
            [
              ("webhooks", List.map (fun (w : Webhooks.t) -> w.schema) webhooks);
            ]
          ~profile ~spec ~library:"github_api" ()
      in
      mkdir_p outdir;
      List.iter
        (fun (f, s) ->
          Out_channel.with_open_bin (Filename.concat outdir f) (fun oc ->
              output_string oc s))
        r.files;
      List.iter
        (fun (f, (s : Normalise.skipped)) ->
          Printf.printf "  skipped %s.%s (%s %s): %s\n" f s.sk_fn s.sk_meth
            s.sk_path s.reason)
        r.skipped;
      Printf.printf
        "%d groups, %d operations (%d skipped), %d schemas in %d units\n"
        r.groups r.operations (List.length r.skipped) r.schemas r.units;
      let mli, ml = Webhooks.generate ~module_of:r.schema_module webhooks in
      mkdir_p webhooks_dir;
      Out_channel.with_open_bin (Filename.concat webhooks_dir "event.mli")
        (fun oc -> output_string oc mli);
      Out_channel.with_open_bin (Filename.concat webhooks_dir "event.ml")
        (fun oc -> output_string oc ml);
      Printf.printf "%d webhooks, %d events\n" (List.length webhooks)
        (List.length
           (List.sort_uniq compare
              (List.map (fun (w : Webhooks.t) -> w.event) webhooks)));
      if r.skipped <> [] then exit 1
  | _ ->
      prerr_endline "usage: github-gen SPEC OVERRIDES OUTDIR WEBHOOKS_DIR";
      exit 2
