include Openapi_async.Make (Github_api.Api)

(* GitHub's rule by default: requests under its limit of 500,000 nodes. *)
module Graphql = struct
  include Graphql_select_openapi.Make (Runner)

  module Client = struct
    include Client

    let make ?path ?compact ?batch ?ids ?(cost = Graphql_select.Cost.github ())
        ?on_budget runner =
      make ?path ?compact ?batch ?ids ~cost ?on_budget runner
  end
end
