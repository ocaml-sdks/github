(** Send GitHub's REST operations and GraphQL queries with Lwt.

    This is the runner of [Openapi_lwt], made for GitHub's API
    ({!Github_api.Api}): its functions return Lwt promises, and [Openapi_lwt.S] documents them.
    GitHub's settings come with it: the base URL
    [https://api.github.com], the API version 2026-03-10, and the retry
    rules and pacing that GitHub asks for. {!Client.from_env} reads a
    token in [GITHUB_TOKEN] and a base URL in [GITHUB_BASE_URL], and
    [GITHUB_LOG=debug] logs every request on stderr. For public data,
    [Client.make (Openapi_runner.Headers [])] is a client without a
    token.

    Natively, the requests go through httpc, openapi-lwt's default
    backend; a program may link another one instead, such as
    [openapi-lwt-curl]. Compiled with js_of_ocaml or wasm_of_ocaml, it
    links [openapi-lwt-js], which uses [fetch]. *)

include Openapi_lwt.S

module Graphql : module type of Graphql_select_openapi.Make (Runner)
(** GraphQL queries, sent with the credentials, retries and pacing of a
    REST client. Build a query with graphql-select and the modules of
    [github-graphql], make a GraphQL client with
    [Graphql.Client.make client], and send the query with
    [Graphql.query graphql query]. By default, the GraphQL client's
    [drain_all], [fetch] and [lookup] keep each request under GitHub's
    limit of 500,000 nodes, as [Graphql_select.Cost.github] counts them;
    [Client.make ~cost] gives another rule. With
    [Client.make ~wait_for_budget:600.], a query waits up to ten minutes
    for the hour's budget of points to come back once it is spent; there
    is no wait by default. *)
