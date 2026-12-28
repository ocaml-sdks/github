## 0.1.0

First release.

- `github-api`: GitHub's whole REST API, version 2026-03-10: 1,297
  operations in 46 modules, generated from GitHub's OpenAPI description
  with openapi-gen, with their documentation. Integers are `int`s,
  except ids, Unix times, sizes in bytes or KB, durations in
  milliseconds and amounts in cents, which are `int64`s.
  Paginated lists follow the `Link` header. Checks such as "is this
  repository starred?" give a `bool`. Release assets are uploaded to
  `uploads.github.com`, with their own media type. Operations that
  answer in other media types have a function for each, such as
  `Repos.get_commit_diff`, `get_commit_patch` and `get_commit_sha`, and
  `Repos.get_release_asset_bytes` gives a release's file, which
  `download` streams. A few corrections to the description,
  `gen/overrides.json`, make an issue's title a string and its milestone
  a number. The
  payloads of GitHub's 276 webhooks are types too, such as
  `Github_api.Webhook_issues_opened`.
- `github-graphql`: GitHub's GraphQL API, one module per type of its
  schema, for graphql-select's typed queries, generated with
  graphql-gen. Integers follow the same rule as the REST API's: an
  issue's `number` is an `int` in both. Each connection field that
  takes `first` and `after` has a variant, such as
  `Repository.issues_paged`, whose pages carry the query of the next
  one, which the runners' `Graphql.drain` runs, and `Graphql.drain_all`
  for many connections at once, their next pages in one request. The
  objects that `node` finds have a `lookup` by their IDs, such as
  `Issue.lookup`, which the runners' `Graphql.lookup` sends in chunks.
  The runners' `Graphql.fetch` runs queries that depend on each other's
  results in rounds, with the lookups of a round in one `nodes` field
  for each selection. These put no more nodes in a request than
  GitHub's limit of 500,000 allows, by `Graphql_select.Cost.github`.
  With `~wait_for_budget`, a GraphQL client waits for the hour's budget
  of points to come back rather than fail once it is spent.
  Interfaces and unions have type conditions on their object types and
  on the other interfaces that these implement, such as
  `Node.on_closable`.
- `github-api-lwt`, `github-api-eio`, `github-api-async`: the runners,
  which send REST operations and GraphQL queries with GitHub's base URL,
  API version, retry rules (rate limits, including GraphQL's) and pacing
  (four requests at once, one mutation a second). A client without a
  token reads public data.
- A codec is built when it is first used, so that a program in
  JavaScript or WebAssembly links only the codecs that it uses.
- The runners send their requests with httpc (ocaml-sdks/navette), which
  is openapi-gen's default: a native program needs no backend of its own.
  With Eio, `Github_eio.make` takes a switch, which holds the
  connections.
  Plain http only goes to this machine and its local link, unless the
  client is made with `~allow_http:true`, as for a mock server on
  another host.
- `github-app`: GitHub Apps. `Github_app.jwt` writes the app's JSON Web
  Token, signed with its private key by a function: openapi-gen's
  `openapi-jwt` natively, `openapi-jwt-webcrypto` in JavaScript and
  WebAssembly, or a key service. `Github_app.Make` gives, for any of
  the three runners, a credentials provider of installation tokens: it
  keeps a token until five minutes before it expires, gets a new one
  when GitHub rejects it, and one at a time. Its signer may be waited
  for, as WebCrypto's must.
- `github-app.oauth`: user access tokens, which act for a person.
  `Github_oauth.client` gives GitHub's endpoints, on github.com or a
  GitHub Enterprise Server, to openapi-gen's `openapi-oauth2`, which
  does the device flow, the web flow with a listener on `127.0.0.1`,
  and the refresh of tokens that expire. GitHub replaces a refresh
  token each time it is used, so the lock that `openapi-oauth2` takes
  has `protect`, under which a refresh goes on when the request that
  started it is cancelled.
- `github-webhooks`: GitHub's webhooks. `Github_webhooks.verify` checks
  a delivery's signature (`X-Hub-Signature-256`) in constant time, and
  `Github_webhooks.decode` reads its event (`X-GitHub-Event`) into a
  variant of GitHub's 76 events, each with its payload or a variant of
  its actions, JSON or form-encoded. Unknown events and actions are
  `Other`, with their JSON, and a payload that does not decode keeps
  its JSON in the error. `Github_webhooks.decode_only` decodes the
  events that a program names, such as
  `Event.Decoder.[ pull_request; push ]`, and links only their payloads'
  codecs, which keeps a JavaScript program small. Pure OCaml: it works
  in JavaScript and WebAssembly too.
