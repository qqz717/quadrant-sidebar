#!/usr/bin/env bash
# Requires Bash, Git, mktemp, Node.js (upstream pins 26.15.1) and pnpm 12.26.0.
set -euo pipefail
unset CDPATH GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_OBJECT_DIRECTORY
export GIT_NO_REPLACE_OBJECTS=1
fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }
[[ $# -le 1 ]] || fail 'Usage: bash build.sh [clean-upstream-directory]'
for tool in git mktemp node pnpm; do
  command -v "$tool" >/dev/null || fail "Missing dependency: $tool"
done

tag=v0.1.18
base=54edf6af83e72fefa86c2977afdd762b9075101c
tree=37fca78c4c258cfcb9418e5a2575690e228834cd
patch="$(cd -- "$(dirname -- "$0")" && pwd -P)/quadrant-sidebar.patch"
digest=$(node -e 'console.log(require("node:crypto").createHash("sha256").update(require("node:fs").readFileSync(process.argv[1])).digest("hex"))' "$patch")
[[ $digest == 5198f01acb68a47bb0bfa9b7a4733345abc10827f039cae8e1af681708f2db81 ]] ||
  fail 'Patch checksum mismatch. Get a fresh copy of the release.'

source_url=https://github.com/pingdotgg/t3code.git
branch=(--branch "$tag")
if [[ $# == 1 ]]; then
  [[ -d $1 ]] || fail 'Expected a local Git checkout.'
  source_url=$(cd -- "$1" && pwd -P)
  [[ -e "$source_url/.git" ]] || fail 'Pass the root of a Git checkout.'
  [[ $(git -C "$source_url" rev-parse HEAD) == "$base" ]] || fail "Expected $tag ($base)."
  changes=$(git --no-optional-locks -C "$source_url" status --porcelain --untracked-files=all)
  [[ -z $changes ]] || fail 'Local checkout is dirty. Use a clean checkout.'
  branch=(--single-branch)
fi

tmp=$(cd -- "${TMPDIR:-/tmp}" && pwd -P)
if [[ $# == 1 && "$tmp/" == "$source_url/"* ]]; then
  fail 'Choose a TMPDIR outside the input checkout.'
fi
work=$(mktemp -d "$tmp/quadrant-sidebar.XXXXXXXX")
printf 'Build directory: %s\n' "$work"
git -c core.autocrlf=false clone --no-local --depth 1 --no-checkout "${branch[@]}" -- "$source_url" "$work/source"
cd "$work/source"
[[ $(git rev-parse HEAD) == "$base" ]] || fail "Unexpected upstream commit. Expected $base."
git checkout --quiet --detach "$base"
git apply --check --index "$patch"
git apply --index "$patch"
[[ $(git write-tree) == "$tree" ]] || fail 'Patched source differs from the release.'
printf 'Verified %s (%s) and patched tree %s\n' "$tag" "$base" "$tree"

unset VITE_HTTP_URL VITE_WS_URL
export CI=1 T3CODE_WEB_SOURCEMAP=0
[[ $(pnpm --version) == 12.26.0 ]] || fail 'Use pnpm 12.26.0 as pinned by upstream.'
pnpm --filter . --filter '@t3tools/web...' install --frozen-lockfile --ignore-scripts
cd apps/web
../../node_modules/.bin/vp test run --project unit \
  src/components/Sidebar.logic.test.ts src/components/sidebar/priorityVisibility.test.ts \
  src/components/CommandPalette.logic.test.ts src/contextMenuFallback.test.ts
../../node_modules/.bin/vp build
[[ -s dist/index.html ]] || fail 'Missing dist/index.html.'
printf '\nFrontend directory: %s/dist\nEntry point: %s/dist/index.html\n' "$PWD" "$PWD"
