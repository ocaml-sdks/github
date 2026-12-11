(** Send GitHub's REST operations and GraphQL queries with Async.

    This is the runner of [Openapi_async], made for GitHub's API
    ({!Github_api.Api}): its functions return Async deferreds, and [Openapi_async.S] documents them.
    GitHub's settings come with it: the base URL
    [https://api.github.com], the API version 2026-03-10, and the retry
    rules and pacing that GitHub asks for. {!Client.from_env} reads a
    token in [GITHUB_TOKEN] and a base URL in [GITHUB_BASE_URL], and
    [GITHUB_LOG=debug] logs every request on stderr. For public data,
    [Client.make (Openapi_runner.Headers [])] is a client without a
    token. *)

include Openapi_async.S

module Graphql : module type of Graphql_select_openapi.Make (Runner)
(** GraphQL queries, sent by the same clients as REST operations. Build
    a query with graphql-select and the modules of [github-graphql], and
    send it with [Graphql.query client query]. Its [drain_all], [fetch]
    and [lookup] keep each request under GitHub's limit of 500,000 nodes,
    as [Graphql_select.Cost.github] counts them, unless given another
    [~cost]. *)
