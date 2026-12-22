(lang dune 3.18)
(name github-api)
(generate_opam_files true)
(license ISC)
(authors "Jérôme Vouillon")
(maintainers "Jérôme Vouillon <jerome.vouillon@gmail.com>")
(source (github ocaml-sdks/github))
(documentation https://ocaml-sdks.github.io/github/)
(maintenance_intent "(latest)")

(package
 (name github-api)
 (synopsis "Bindings for GitHub's whole REST API, generated from its OpenAPI description")
 (description "All of GitHub's REST operations (version 2026-03-10), one module per group (Github_api.Repos, Github_api.Issues, ...), with a type and a jsont codec for each schema. An operation describes a request and decodes its response, without I/O: run it with github-api-lwt, github-api-eio or github-api-async.")
 (tags (github rest openapi))
 (depends (ocaml (>= 4.14)) dune (openapi-runtime (>= 0.1.0)) (jsont (>= 0.4.0)) (ptime (>= 1.2.0)) (bytesrw (and (>= 0.1.0) :with-test))))

(package
 (name github-graphql)
 (synopsis "GitHub's GraphQL API as typed graphql-select queries, generated from its schema")
 (description "One module per type of GitHub's GraphQL schema (Github_graphql.Repository, Github_graphql.Issue, ...), with a value per field, for graphql-select's typed queries. Send them with the runners of github-api-lwt, github-api-eio or github-api-async.")
 (tags (github graphql))
 (depends (ocaml (>= 4.14)) dune (graphql-select (>= 0.1.0)) (jsont (>= 0.4.0)) (ptime (>= 1.2.0))))

(package
 (name github-api-lwt)
 (synopsis "Run GitHub's REST and GraphQL operations with Lwt, natively and in JavaScript")
 (description "openapi-lwt with GitHub's base URL, API version, credentials, retry rules and pacing, for REST operations and GraphQL queries. openapi-lwt is a dune virtual library: link one of openapi-lwt-curl, openapi-lwt-cohttp (native) or openapi-lwt-js (js_of_ocaml / wasm_of_ocaml).")
 (tags (github lwt))
 (depends (ocaml (>= 4.14)) dune (github-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-lwt (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0)) (lwt (>= 5.7.0))))

(package
 (name github-api-eio)
 (synopsis "Run GitHub's REST and GraphQL operations with Eio")
 (description "openapi-eio (cohttp-eio, with TLS from tls-eio) with GitHub's base URL, API version, credentials, retry rules and pacing, for REST operations and GraphQL queries.")
 (tags (github eio))
 (depends (ocaml (>= 5.1)) dune (github-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-eio (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0))))

(package
 (name github-api-async)
 (synopsis "Run GitHub's REST and GraphQL operations with Async")
 (description "openapi-async with GitHub's base URL, API version, credentials, retry rules and pacing, for REST operations and GraphQL queries. A program links openapi-async's backend too: openapi-async-curl, with libcurl.")
 (tags (github async))
 (depends (ocaml (>= 5.1)) dune (github-api (= :version)) (openapi-runtime (>= 0.1.0)) (openapi-async (>= 0.1.0)) (graphql-select-openapi (>= 0.1.0))))

(package
 (name github-app)
 (synopsis "Act as a GitHub App, or for a user: JWTs, installation tokens, and OAuth user tokens for the GitHub runners")
 (description "Writes the JSON Web Tokens with which a GitHub App authenticates as itself, signed with the app's RSA private key by openapi-jwt (natively) or openapi-jwt-webcrypto (in JavaScript and WebAssembly), and gets installation access tokens, which it keeps and renews, as a credentials provider for the clients of github-api-lwt, github-api-eio and github-api-async. github-app.oauth gives GitHub's OAuth endpoints for openapi-oauth2, for user access tokens.")
 (tags (github jwt))
 (depends (ocaml (>= 4.14)) dune (github-api (= :version)) (openapi-runtime (>= 0.1.0)) (jsont (>= 0.4.0)) (ptime (>= 1.2.0))
  (openapi-oauth2 (>= 0.1.0)) (openapi-jwt (and (>= 0.1.0) :with-test)) (lwt (and (>= 5.7.0) :with-test)) (x509 (and (>= 1.0.0) :with-test))
  (mirage-crypto-pk (and (>= 1.0.0) :with-test)) (base64 (and (>= 3.0.0) :with-test))))

(package
 (name github-webhooks)
 (synopsis "GitHub's webhooks: check a delivery's signature and decode its event")
 (description "Checks that a webhook delivery comes from GitHub (the HMAC-SHA256 of its body, X-Hub-Signature-256) and decodes its event, by its X-GitHub-Event header and its payload's action, into the payload types of github-api, generated from GitHub's OpenAPI description.")
 (tags (github webhooks))
 (depends (ocaml (>= 4.14)) dune (github-api (= :version)) (openapi-runtime (>= 0.1.0)) (jsont (>= 0.4.0))))
