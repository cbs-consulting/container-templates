#!/usr/bin/env bash
# Fails if a Template changed since the given commit without getting a new version. The
# publish step skips a version that is already in the registry, so such a change would never
# reach anyone.
#
# Usage: test/versions.sh <base commit>
set -euo pipefail
cd "$(dirname "$0")/.."

base=$1
registry=https://ghcr.io
namespace=cbs-consulting/container-templates
git rev-parse --verify --quiet "$base^{commit}" >/dev/null || { echo "Unknown commit: $base" >&2; exit 1; }

# Prints the HTTP status, and writes the body to the given file.
request() {
  curl -sS --retry 3 --max-time 30 -o "$1" -w '%{http_code}' "${@:2}"
}

is_published() {
  local repository=$namespace/$1 version=$2 body status token
  body=$(mktemp)
  status=$(request "$body" "$registry/token?scope=repository:$repository:pull")
  case $status in
    200) token=$(jq -r .token "$body") ;;
    401 | 403) return 1 ;; # A Template that was never published.
    *) echo "Could not ask $registry about $repository: HTTP $status" >&2; exit 1 ;;
  esac
  status=$(request /dev/null -H "Authorization: Bearer $token" \
    -H 'Accept: application/vnd.oci.image.manifest.v1+json' \
    "$registry/v2/$repository/manifests/$version")
  case $status in
    200) return 0 ;;
    404) return 1 ;;
    *) echo "Could not ask $registry about $repository:$version: HTTP $status" >&2; exit 1 ;;
  esac
}

failed=0
for template in src/*/; do
  id=$(basename "$template")
  manifest=${template}devcontainer-template.json

  if git diff --quiet "$base" HEAD -- "$template"; then
    echo "$id: not changed"
    continue
  fi

  version=$(jq -er .version "$manifest")
  old_version=$(git show "$base:$manifest" 2>/dev/null | jq -r .version || true)
  if [ "$version" = "$old_version" ]; then
    echo "::error file=$manifest::$id changed, but its version is still $version. Bump it, or the change is not published."
    failed=1
  elif is_published "$id" "$version"; then
    echo "::error file=$manifest::$id $version is already published. Choose a new version."
    failed=1
  else
    echo "$id: changed, new version $version"
  fi
done
exit "$failed"
