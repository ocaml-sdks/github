include Openapi_async.Make (Github_api.Api)

(* GitHub's rule by default: requests under its limit of 500,000 nodes. *)
module Graphql = struct
  include Graphql_select_openapi.Make (Runner)

  let cost = Graphql_select.Cost.github ()

  let drain_all client ?base_url ?path ?compact ?operation_name ?batch
      ?(cost = cost) pages =
    drain_all client ?base_url ?path ?compact ?operation_name ?batch ~cost pages

  let lookup client ?base_url ?path ?compact ?operation_name ?batch
      ?(cost = cost) nodes ids =
    lookup client ?base_url ?path ?compact ?operation_name ?batch ~cost nodes
      ids

  let fetch client ?base_url ?path ?compact ?operation_name ?batch ?ids
      ?(cost = cost) t =
    fetch client ?base_url ?path ?compact ?operation_name ?batch ?ids ~cost t
end
