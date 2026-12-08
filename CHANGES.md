## 0.1.0

First release.

- `github-api`: GitHub's whole REST API, version 2026-03-10: 1,288
  operations in 46 modules, generated from GitHub's OpenAPI description
  with openapi-gen, with their documentation. Integers are `int`s,
  except ids, Unix times, sizes in bytes and durations in milliseconds,
  which are `int64`s.
  Paginated lists follow the `Link` header. Checks such as "is this
  repository starred?" give a `bool`. Release assets are uploaded to
  `uploads.github.com`, with their own media type.
- `github-graphql`: GitHub's GraphQL API, one module per type of its
  schema, for graphql-select's typed queries, generated with
  graphql-gen. Integers follow the same rule as the REST API's: an
  issue's `number` is an `int` in both.
- `github-api-lwt`, `github-api-eio`, `github-api-async`: the runners,
  which send REST operations and GraphQL queries with GitHub's base URL,
  API version, retry rules (rate limits, including GraphQL's) and pacing
  (four requests at once, one mutation a second). A client without a
  token reads public data.
