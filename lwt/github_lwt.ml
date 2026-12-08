include Openapi_lwt.Make (Github_api.Api)
module Graphql = Graphql_select_openapi.Make (Runner)
