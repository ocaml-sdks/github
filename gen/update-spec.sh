#!/bin/sh
# gen/update-spec.sh [REST_REV [GRAPHQL_REV]]: update gen/spec/ to the
# REST description of github/rest-api-description and the GraphQL schema
# of octokit/graphql-schema at REST_REV and GRAPHQL_REV (commits, by
# default the latest on main), regenerate the bindings (gen/gen-api.sh),
# and print what changed in their interfaces (openapi-gen-diff, from
# openapi-gen: modules, values and types removed or added). Review the changes with
# git diff, then commit gen/spec, api/, graphql/ and webhooks/event.ml(i)
# together.
#
# The REST description stays at the API version that gen/spec/VERSION
# names. When GitHub publishes a newer one, the last line says so: moving
# to it changes the version that each request asks for, which is a
# decision to take by hand.
#
# It asks api.github.com for the commits, with $GH_TOKEN if it is set.
set -eu
cd "$(dirname "$0")/.."
REST_REV=${1:-main}
GRAPHQL_REV=${2:-main}
REST_REPO=github/rest-api-description
GRAPHQL_REPO=octokit/graphql-schema
REST_PATH=$(awk '$1 == "rest" { print $4 }' gen/spec/VERSION)
GRAPHQL_PATH=$(awk '$1 == "graphql" { print $4 }' gen/spec/VERSION)
[ -n "$REST_PATH" ] && [ -n "$GRAPHQL_PATH" ] || { echo "gen/spec/VERSION: no rest or graphql line" >&2; exit 1; }

api() {
  if [ -n "${GH_TOKEN:-}" ]; then
    curl -sfL -H "Authorization: Bearer $GH_TOKEN" "https://api.github.com/$1"
  else
    curl -sfL "https://api.github.com/$1"
  fi
}

# commit REPO REV: "SHA DATE", the commit and the day it was made.
commit() {
  info=$(api "repos/$1/commits/$2") || { echo "cannot find $1@$2" >&2; exit 1; }
  sha=$(printf '%s' "$info" | sed -n 's/^  "sha": "\([0-9a-f]*\)".*/\1/p' | head -1)
  date=$(printf '%s' "$info" | sed -n 's/.*"date": "\([0-9-]*\)T.*/\1/p' | head -1)
  [ -n "$sha" ] || { echo "cannot read the commit of $1@$2" >&2; exit 1; }
  echo "$sha $date"
}

old() { awk -v k="$1" '$1 == k { print substr($3, 1, 7) }' gen/spec/VERSION; }

set -- $(commit "$REST_REPO" "$REST_REV")
REST_SHA=$1 REST_DATE=$2
set -- $(commit "$GRAPHQL_REPO" "$GRAPHQL_REV")
GRAPHQL_SHA=$1 GRAPHQL_DATE=$2
echo "rest: $REST_REPO@$(old rest) -> @$(printf '%.7s' "$REST_SHA") ($REST_DATE), $REST_PATH"
echo "graphql: $GRAPHQL_REPO@$(old graphql) -> @$(printf '%.7s' "$GRAPHQL_SHA") ($GRAPHQL_DATE), $GRAPHQL_PATH"

OLD=$(mktemp -d)
trap 'rm -rf "$OLD" gen/spec/*.new' EXIT INT TERM
curl -sfL "https://raw.githubusercontent.com/$REST_REPO/$REST_SHA/$REST_PATH" -o gen/spec/api.github.com.json.new ||
  { echo "cannot download $REST_PATH at $REST_REPO@$REST_SHA" >&2; exit 1; }
curl -sfL "https://raw.githubusercontent.com/$GRAPHQL_REPO/$GRAPHQL_SHA/$GRAPHQL_PATH" -o gen/spec/graphql-schema.json.new ||
  { echo "cannot download $GRAPHQL_PATH at $GRAPHQL_REPO@$GRAPHQL_SHA" >&2; exit 1; }
if cmp -s gen/spec/api.github.com.json.new gen/spec/api.github.com.json &&
  cmp -s gen/spec/graphql-schema.json.new gen/spec/graphql-schema.json; then
  echo "The specifications have not changed."
else
  cp -r api graphql "$OLD"
  mkdir "$OLD/webhooks" "$OLD/webhooks.new"
  cp webhooks/event.mli "$OLD/webhooks"
  mv gen/spec/api.github.com.json.new gen/spec/api.github.com.json
  mv gen/spec/graphql-schema.json.new gen/spec/graphql-schema.json
  {
    echo "rest $REST_REPO $REST_SHA $REST_PATH"
    echo "graphql $GRAPHQL_REPO $GRAPHQL_SHA $GRAPHQL_PATH"
  } > gen/spec/VERSION
  ./gen/gen-api.sh
  cp webhooks/event.mli "$OLD/webhooks.new"
  # openapi-gen-diff: from a checkout linked as openapi-gen (see
  # README.md), or else installed.
  if [ -d openapi-gen/gen/diff ]; then
    dune build ./openapi-gen/gen/diff/openapi_gen_diff.exe
    DIFF=./_build/default/openapi-gen/gen/diff/openapi_gen_diff.exe
  else
    DIFF=openapi-gen-diff
  fi
  echo "== REST (api/)"
  "$DIFF" -name REST "$OLD/api" api
  echo "== GraphQL (graphql/)"
  "$DIFF" -name GraphQL "$OLD/graphql" graphql
  echo "== Webhooks (webhooks/event.mli)"
  "$DIFF" -name Webhooks "$OLD/webhooks" "$OLD/webhooks.new"
fi

# The API versions that the repository describes, as
# api.github.com.YYYY-MM-DD.json next to the description in use.
CURRENT=$(printf '%s' "$REST_PATH" | sed -n 's/.*api\.github\.com\.\([0-9-]*\)\.json$/\1/p')
LATEST=$(api "repos/$REST_REPO/contents/$(dirname "$REST_PATH")?ref=$REST_SHA" |
  grep -o '"name": *"api\.github\.com\.[0-9-]*\.json"' | sed 's/.*\.\([0-9-]*\)\.json"/\1/' | sort | tail -1)
if [ -n "$CURRENT" ] && [ -n "$LATEST" ] && [ "$LATEST" \> "$CURRENT" ]; then
  echo "New API version: $LATEST, after $CURRENT, which the bindings use."
fi
