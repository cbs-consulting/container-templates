#!/usr/bin/env bash
# Starts the btp-generator Template in an empty folder, lets the generator create a CAP
# project and checks the result. Needs Docker and the Dev Container CLI.
#
# The generator gets its answers from a file, because nobody can type them here. Everything
# else runs as it does for a user, whichever lifecycle command starts the generator.
set -euo pipefail

generator='yo @cbs-consulting/btp'
template=$(cd "$(dirname "$0")/../src/btp-generator" && pwd)
workdir=$(mktemp -d)
# `cds init` rejects folder names with a dot, which mktemp creates.
project=$workdir/template-test

cleanup() {
  docker ps -aq --filter "label=devcontainer.local_folder=$project" | xargs -r docker rm -f >/dev/null
  rm -rf "$workdir" || true
}
trap cleanup EXIT

fail() {
  echo "FAILED: $1" >&2
  exit 1
}

mkdir "$project"
cp -R "$template/.devcontainer" "$project/"

files=$(grep -rlF "$generator" "$project/.devcontainer") || fail "The Template does not run '$generator'."
options='--answers .devcontainer/answers.json'
grep -rqF -- '--force' "$project/.devcontainer" || options="--force $options"
xargs sed -i "s|$generator|& $options|g" <<<"$files"
cat >"$project/.devcontainer/answers.json" <<'JSON'
{
  "kind": "cap",
  "projectName": "Template Test",
  "customerName": "cbs",
  "useAzureDevOps": false
}
JSON

# `script` provides a terminal, as VS Code does. The timeout catches a question that the
# answers don't cover.
timeout 20m script -qefc "devcontainer up --workspace-folder '$project'" /dev/null </dev/null ||
  fail "The container or the generator did not finish."

for file in package.json mta.yaml node_modules .devcontainer/devcontainer.json; do
  [ -e "$project/$file" ] || fail "The generator did not create $file."
done
if grep -qF "$generator" "$project/.devcontainer/devcontainer.json"; then
  fail "The generator did not replace the Template's devcontainer.json."
fi

echo "OK: btp-generator created a CAP project."
