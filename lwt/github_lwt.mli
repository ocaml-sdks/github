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

    The program links one backend: [openapi-lwt-curl] or
    [openapi-lwt-cohttp] natively, or [openapi-lwt-js], which uses
    [fetch], when compiled with js_of_ocaml or wasm_of_ocaml. *)

include Openapi_lwt.S

(** GraphQL queries, sent by the same clients as REST operations. Build
    a query with graphql-select and the modules of [github-graphql], and
    send it with [Graphql.query client query]. Its [drain_all], [fetch]
    and [lookup] keep each request under GitHub's limit of 500,000 nodes,
    as [Graphql_select.Cost.github] counts them, unless given another
    [~cost]. *)
module Graphql : module type of Graphql_select_openapi.Make (Runner)
