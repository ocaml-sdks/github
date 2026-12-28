# OCaml bindings for GitHub

This repository lets you use GitHub's APIs from OCaml:

- **The REST API**, every operation, in modules such as
  `Github_api.Repos` and `Github_api.Issues`, generated from GitHub's
  [OpenAPI description](https://github.com/github/rest-api-description)
  with its documentation.
- **The GraphQL API**, as typed queries: one module per type of GitHub's
  schema, such as `Github_graphql.Repository`, generated from the
  schema.
- **Webhooks**: the check of a delivery's signature, and its event,
  decoded into the payload types of GitHub's description.
- **GitHub Apps**: the app's JSON Web Token, and installation tokens.

One client sends both, with Lwt, Eio or Async, natively or, with Lwt,
in JavaScript and WebAssembly. It retries failed requests and paces
them as GitHub asks.

The generators, the runtime and the runners are separate projects,
[openapi-gen](https://github.com/ocaml-sdks/openapi-gen) and
[graphql-gen](https://github.com/ocaml-sdks/graphql-gen).

## Getting started

The packages are not released yet. Pin them from this repository, from
openapi-gen and graphql-gen, and from navette, whose httpc sends the
requests:

<!-- $MDX skip -->
```sh
for p in navette-kit navette-wire navette-httpc navette-httpd navette-lwt navette-eio navette-async; do
  opam pin add -n $p.0.1 git+https://github.com/ocaml-sdks/navette.git
done
opam pin add -n git+https://github.com/ocaml-sdks/openapi-gen.git
opam pin add -n git+https://github.com/ocaml-sdks/graphql-gen.git
opam pin add -n git+https://github.com/ocaml-sdks/github.git
opam install github-api-lwt
```

### Calling the REST API

This program prints a repository's description and its number of stars.
Its `dune` file:

<!-- $MDX skip -->
```dune
(executable
 (name main)
 (libraries github-api github-api-lwt lwt.unix))
```

and `main.ml`:

```ocaml
let () =
  let client = Github_lwt.Client.make (Openapi_runner.Headers []) in
  Lwt_main.run
    (let open Lwt.Syntax in
     let+ r = Github_lwt.run client (Github_api.Repos.get ~owner:"ocaml" ~repo:"dune" ()) in
     Printf.printf "%s: %d stars\n" (Option.value r.description ~default:"") r.stargazers_count)
```

`Github_api.Repos.get` describes the request, and `Github_lwt.run`
sends it and decodes the response, a `Github_api.Full_repository.t`, with httpc, openapi-lwt's
default HTTP client.

This client has no token. GitHub serves public data without one, 60
requests an hour. With a token, the limit is 5,000 an hour, and private
data and changes are allowed: `Github_lwt.Client.from_env ()` reads the
token in `GITHUB_TOKEN`. Set `GITHUB_LOG=debug` to see each request on
stderr, without the token.
`GITHUB_LOG=trace` also prints the bodies of requests and responses, the
first 4 KB of each. They hold whatever the API exchanges, secrets
included, so use `trace` to debug, not in logs that others read.

### Pages

GitHub's lists come in pages. `run` gets one page, and `all` follows the
pages to the end:

```ocaml
let open_issues client =
  let open Lwt.Syntax in
  let+ issues =
    Github_lwt.all client
      (Github_api.Issues.list_for_repo ~owner:"ocaml" ~repo:"dune" ~state:Open ~per_page:100 ())
  in
  List.map (fun (i : Github_api.Issue.t) -> (i.number, i.title)) issues
```

GitHub lists pull requests among issues. A pull request's `Issue.t` has
a `pull_request` field. `items` gives the issues one by one instead, as
an `Lwt_seq.t`, and requests a page only when the issues of the one
before have been used.

### Diffs, files and other formats

Some operations answer in other formats than JSON on request, and get a
function for each, named after the format: `Repos.get_commit_diff`
gives a commit as a diff, `Repos.get_commit_patch` as a patch, and
`Repos.get_release_asset_bytes` gives the file of a release:

```ocaml
let commit_diff client ~sha =
  Github_lwt.run client (Github_api.Repos.get_commit_diff ~owner:"ocaml" ~repo:"dune" ~ref:sha ())
```

GitHub sends a release's files from another host, to which the client
follows the redirect, without the token. `run` returns the whole file as
a string. For a large file, `download` hands over the body as it
arrives, here written to a file:

```ocaml
let save_asset client ~owner ~repo ~asset_id path =
  let open Lwt.Syntax in
  let* d = Github_lwt.download client (Github_api.Repos.get_release_asset_bytes ~owner ~repo ~asset_id ()) in
  Lwt_io.with_file ~mode:Output path (fun oc -> Lwt_stream.iter_s (Lwt_io.write oc) d.body)
```

### Queries to the GraphQL API

A GraphQL query picks the fields it wants. Here, the number, title and
author of a repository's first 20 open issues:

```ocaml
let query =
  let open Github_graphql in
  let open Graphql_select.Selection in
  Query.repository ~owner:"ocaml" ~name:"dune"
    (Repository.issues ~first:20 ~states:[ `OPEN ]
       (Connection.nodes
          (let+ number = Issue.number
           and+ title = Issue.title
           and+ author = Issue.author Actor.login in
           (number, title, author))))

let print_issues () =
  let graphql = Github_lwt.Graphql.Client.make (Github_lwt.Client.from_env ()) in
  Lwt_main.run
    (let open Lwt.Syntax in
     let+ r = Github_lwt.Graphql.query graphql query in
     match r with
     | Ok (Some issues) ->
         List.iter
           (fun (n, title, author) -> Printf.printf "#%d %s (%s)\n" n title (Option.value author ~default:"ghost"))
           issues
     | Ok None -> print_endline "No such repository"
     | Error e -> Format.eprintf "%a@." Graphql_select_openapi.Failure.pp e)
```

`Graphql.Client.make` makes a GraphQL client from a REST client, whose
token, retries and pacing it uses. The query's type follows the schema: `repository` may be `null`, so the
result is an option, and so is an issue's author, which may be a deleted
account. The program needs `github-graphql` and `graphql-select-openapi`
too. GitHub's GraphQL API needs a token, even for public data.
[`examples/issues.ml`](examples/issues.ml) gets all the open issues
with their labels, page after page: `Repository.issues_paged` and
`Issue.labels_paged` give pages that carry the query of the next one,
and `Github_lwt.Graphql.drain` runs those queries. `Graphql.drain_all`
gets the next pages of the labels of many issues in one request, and
puts no more queries in a request than GitHub's limit of 500,000 nodes
allows, as `Graphql_select.Cost.github` counts them. A lower limit,
given to `Graphql.Client.make` as
`~cost:(Graphql_select.Cost.github ~max:50_000 ())`, makes smaller
requests.

GraphQL queries have a budget of their own, 5,000 points an hour with a
token, which GitHub reports in each response's headers. The GraphQL
client keeps it (`Graphql.Client.budget`), and with
`~wait_for_budget:600.`, a query waits up to ten minutes for the hour's
budget to come back once it is spent, rather than fail. There is no wait
by default.

### Errors

A request that fails makes `run` fail with `Openapi_runner.Error`.
`Runner.run` gives a result instead:

```ocaml
let starred client ~owner ~repo =
  let open Lwt.Syntax in
  let+ r =
    Github_lwt.Runner.run client
      (Github_api.Activity.check_repo_is_starred_by_authenticated_user ~owner ~repo ())
  in
  match r with
  | Ok yes -> yes
  | Error e ->
      Format.eprintf "%a@." Openapi_runner.pp_error e;
      false
```

GitHub's checks, such as whether you starred a repository, answer yes
or no: here a `bool`, where a 404 means no.

## Eio and Async

`Github_eio` and `Github_async`, in the packages `github-api-eio` and
`github-api-async`, have the same functions as `Github_lwt`. With Eio, a
function returns its result directly, and a client also takes a
connection context, made from a switch, which holds its connections, and
the Eio environment's network and clock:

```ocaml
let stars env ~owner ~repo =
  Eio.Switch.run @@ fun sw ->
  let conn = Github_eio.make ~sw ~net:(Eio.Stdenv.net env) ~clock:(Eio.Stdenv.clock env) () in
  let client = Github_eio.Client.make (Openapi_runner.Headers []) conn in
  let r = Github_eio.run client (Github_api.Repos.get ~owner ~repo ()) in
  r.stargazers_count
```

Run it inside `Eio_main.run`. openapi-gen's [guide to running
operations](https://github.com/ocaml-sdks/openapi-gen/blob/main/doc/runners.md)
covers clients, pages, errors, retries and logs for the three runners.

## GitHub Apps

A GitHub App acts on the repositories where it is installed, with
tokens of its own rather than a person's. The package `github-app` gets
them. The app signs a **JSON Web Token** (JWT) with its private key,
and exchanges it for an **installation access token**, which lasts an
hour.
`Github_app.Make` turns this into a credentials provider for a client:
it gets a token, keeps it, and gets a new one five minutes before it
expires or when GitHub rejects it.

This function makes a client that acts as the app on a repository where
it is installed. `app` is the app's client ID, and `pem` its private
key, which signs the JWTs, here with `openapi-jwt`:

```ocaml
module Lock = struct
  type t = Lwt_mutex.t

  let create = Lwt_mutex.create
  let with_lock = Lwt_mutex.with_lock
  let protect f = Lwt.no_cancel (f ())
end

module App = Github_app.Make (Github_lwt.Runner) (Lock)

let app_client ~app ~pem ~owner ~repo =
  let open Lwt.Syntax in
  let key = match Openapi_jwt.key_of_pem pem with Ok k -> k | Error m -> failwith m in
  let sign data = Lwt.return (Openapi_jwt.signer key data) in
  let tokens = Github_lwt.Client.make (Openapi_runner.Headers []) in
  let* r = App.run_as_app tokens ~app sign (Github_api.Apps.get_repo_installation ~owner ~repo ()) in
  match r with
  | Error e -> Lwt.fail (Openapi_runner.Error e)
  | Ok (i : Github_api.Installation.t) ->
      let credentials = App.installation tokens ~app sign ~installation_id:i.id in
      Lwt.return (Github_lwt.Client.make ~credentials (Openapi_runner.Headers []))
```

`App.run_as_app` sends a request as the app itself, with a new JWT:
here, to find the installation on the repository. `App.installation`
is the provider, and the client that it is given gets the tokens. That
client must not be the one that the provider serves: that one waits for
a token before each request, and the request for the token would wait
behind it.

The lock lets one request at a time get a new token: the others wait
for it. With Eio, the lock is a mutex:

```ocaml
module Eio_app =
  Github_app.Make
    (Github_eio.Runner)
    (struct
      type t = Eio.Mutex.t

      let create = Eio.Mutex.create
      let with_lock = Eio.Mutex.use_ro
    end)
```

and with Async, a sequencer, `Async.Throttle.Sequencer.create
~continue_on_error:true ()`, with `Async.Throttle.enqueue`.

`openapi-jwt` signs natively. In JavaScript and WebAssembly, with
`github-api-lwt` and its `fetch` backend, `openapi-jwt-webcrypto` signs
with the standard WebCrypto API instead (the tests run it under
Node.js). It reads the same keys and gives the same signatures, but
WebCrypto works asynchronously, so even reading the key gives a promise:

```ocaml
let webcrypto_signer pem =
  let open Lwt.Syntax in
  let+ key = Openapi_jwt_webcrypto.key_of_pem pem in
  match key with
  | Ok key -> Openapi_jwt_webcrypto.signer key
  | Error m -> failwith m
```

The signer is a function, so it can also call a key service that holds
the key, and the program never sees it.

## Acting for a user

A token can also act for a person: the user signs in on GitHub and
allows the app, which then gets a **user access token**. It can do what
both the app and the user may do. `Github_oauth.client`, in
`github-app.oauth`, gives GitHub's endpoints to `openapi-oauth2`, which
does the sign-in with any runner.

The **device flow** suits command line tools. The program shows a code,
which the user enters at `https://github.com/login/device`, and waits
for the token. The app's settings must enable the device flow:

```ocaml
module Oauth = Openapi_oauth2.Make (Github_lwt.Runner) (Lock)

let sign_in ~client_id =
  let open Lwt.Syntax in
  let app = Github_oauth.client client_id in
  let http = Github_lwt.Client.make (Openapi_runner.Headers []) in
  let* d = Oauth.device http app in
  match d with
  | Error e -> Lwt.return (Error e)
  | Ok d ->
      Printf.printf "Enter %s at %s\n%!" (Openapi_oauth2.user_code d) (Openapi_oauth2.verification_uri d);
      Oauth.poll ~sleep:Lwt_unix.sleep http app d
```

A GitHub App's user tokens last 8 hours, and come with a refresh token
that lasts 6 months. `Oauth.credentials` is a credentials provider that
refreshes the token when it is due. Each refresh replaces the refresh
token too, and the old one stops working, so the program saves each new
token as it comes, here with the package `openapi-oauth2-loopback`,
which writes files that only their owner can read:

```ocaml
let user_client ~client_id token =
  let save t =
    (match Openapi_oauth2_loopback.save "github-token.json" t with Ok () -> () | Error m -> prerr_endline m);
    Lwt.return_unit
  in
  let http = Github_lwt.Client.make (Openapi_runner.Headers []) in
  let credentials = Oauth.credentials ~on_refresh:save http (Github_oauth.client client_id) token in
  Github_lwt.Client.make ~credentials (Openapi_runner.Headers [])
```

The **web flow** opens GitHub's authorization page in the user's
browser, which comes back to the program on `127.0.0.1`. It needs the
app's client secret, and the "Redirect URI" `http://127.0.0.1/callback`
in the app's settings, which matches whatever port the program listens
on. openapi-gen's guide,
[User tokens with OAuth](https://github.com/ocaml-sdks/openapi-gen/blob/0.1.0/doc/oauth2.md),
shows it, with the other runners.

## Webhooks

GitHub sends each event to a webhook as a `POST` request, whose body
is the event's payload, in JSON. Two headers matter:
`X-Hub-Signature-256`, the signature of the body with the webhook's
secret, and `X-GitHub-Event`, the event. The package `github-webhooks`
checks the one and decodes the other. This function takes the headers,
with names in lower case, and the body as received:

```ocaml
let handle ~secret ~headers body =
  let header h = List.assoc_opt h headers in
  match (header "x-hub-signature-256", header "x-github-event") with
  | Some signature, Some event when Github_webhooks.verify ~secret ~signature body -> (
      match Github_webhooks.decode ~event body with
      | Ok (Issues (Opened p)) -> Printf.printf "#%d opened: %s\n" p.issue.number p.issue.title
      | Ok (Push p) -> Printf.printf "%s pushed to %s\n" p.pusher.name p.ref
      | Ok _ -> ()
      | Error e -> prerr_endline (Github_webhooks.Event.error_message e))
  | _ -> prerr_endline "Not from GitHub"
```

An event with actions, such as `issues`, has a variant of its actions:
`Issues (Opened p)`, where `p` is a `Github_api.Webhook_issues_opened.t`.
An event or an action that these bindings do not know is `Other`, with
its payload as JSON. A payload that does not decode is an `Error`: the
types follow GitHub's description, which may require a member that an
older payload lacks. When the payload is JSON, the error,
`Invalid { json; message }`, keeps it, so that the program can still
read it, or store it to look at later.

## Packages

The [API documentation](https://ocaml-sdks.github.io/github/) has a page
for each package, and every module of the bindings.

| Package | Contents |
|---|---|
| `github-api` | `Github_api`, the REST API: a module per group of operations, and a type with a jsont codec for each schema |
| `github-graphql` | `Github_graphql`, the GraphQL API: a module per type, for graphql-select's typed queries |
| `github-api-lwt` | `Github_lwt`, which sends REST operations and GraphQL queries with Lwt. Natively, they go through httpc; in JavaScript, link `openapi-lwt-js` |
| `github-api-eio` | `Github_eio`, the same with Eio |
| `github-api-async` | `Github_async`, the same with Async |
| `github-app` | `Github_app`, for GitHub Apps: JWTs, and installation tokens as credentials for the clients; `Github_oauth` (`github-app.oauth`), GitHub's endpoints for user tokens |
| `github-webhooks` | `Github_webhooks`, for webhooks: the signature check, and the events with their payloads |

`github-api-eio` and `github-api-async` need OCaml 5.1 or later. The
other packages work with OCaml 4.14 or later.

The API version is 2026-03-10: each request asks for it, and the
bindings are generated from its description.

## Repository layout

- `api/`, `graphql/`, `webhooks/event.ml(i)`: the generated bindings.
  Do not edit them: `gen/gen-api.sh` writes them again from `gen/spec/`.
- `gen/`: GitHub's front end of openapi-gen, `gen/src/github_gen.ml`,
  and the specifications, at the commits that `gen/spec/VERSION` gives.
  `gen/update-spec.sh` fetches the latest ones, regenerates the
  bindings, and prints what changed in their interfaces. A workflow runs
  it every Monday and opens a pull request when something changed. It
  keeps the API version: when GitHub publishes a newer one, it opens an
  issue instead.
- `lwt/`, `eio/`, `async/`: the runners.
- `app/`, `webhooks/`: GitHub Apps and webhooks.
- `examples/`, `test/`: example programs, and tests without network.
- `checks/live/`: checks against GitHub itself, run by hand with a
  token: writes, uploads, webhook deliveries and GitHub Apps.

For development, check out openapi-gen and graphql-gen next to this
repository, and link them here as `openapi-gen` and `graphql-gen`: dune
then builds everything together.
