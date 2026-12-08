(* github-gen SPEC OUTDIR: the library github_api, GitHub's REST API, from
   its OpenAPI description (gen/spec/api.github.com.json).

   The profile is openapi-gen's github profile with the API version of
   the description: GitHub publishes one description per version, and a
   client must ask for the version its types were generated from. *)

open Openapi_gen

let version = "2026-03-10"

let profile =
  {
    Profile.github with
    generator = "github-gen";
    spec = Printf.sprintf "GitHub's OpenAPI description (version %s)" version;
    env = Some "GITHUB";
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
