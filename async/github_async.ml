include Openapi_async.Make (Github_api.Api)

(* GitHub's rule by default: requests under its limit of 500,000 nodes. *)
module Graphql =
  Graphql_select_openapi.Make_api
    (Runner)
    (struct
      let path = "/graphql"
      let cost = Some (Graphql_select.Cost.github ())
      let wait_for_budget = 0.
    end)
