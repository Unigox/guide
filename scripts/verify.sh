#!/usr/bin/env bash
# Build the Guide in a clean, pinned public renderer checkout. No deployment credentials.
set -euo pipefail
cd -P "$(dirname "$0")/.."
fail() { echo "$1" >&2; exit 1; }
engine=1a5e87ec3d07a4b4d68d2b13b7c5970aab96e203
work=${1:?pass a new output directory outside site/}
[[ "$work" == /* ]] || fail 'Use an absolute output path.'
# Resolve the existing parent before comparing it with the article tree, including on macOS.
parent=$(realpath "$(dirname "$work")")
[[ "$parent" != "$PWD/site" && "$parent" != "$PWD/site/"* ]] || fail 'Build outside site/.'
[[ -d site/content/guide && ! -L site && ! -L site/content && ! -L site/content/guide ]] || fail 'Missing or linked Guide content.'
other=$(find site/content/guide ! -type d ! -type f -print -quit)
if [[ -n "$other" ]]; then
  echo "Only regular files and directories are allowed in the Guide." >&2
  exit 1
fi

mkdir "$work"
git -C "$work" init --quiet
git -C "$work" fetch --no-tags --quiet --depth=1 https://github.com/Unigox/api-guides.git "$engine"
git -C "$work" checkout --quiet --detach FETCH_HEAD
[[ "$(git -C "$work" rev-parse HEAD)" == "$engine" ]] || fail 'Unexpected renderer revision.'
target="$work/site/content/guide"
[[ ! -e "$target" && ! -L "$target" ]] || fail 'Renderer must not include a second Guide.'
cp -R site/content/guide "$target"

cd "$work/site"
export DOCS_SPACE=guide NEXT_TELEMETRY_DISABLED=1
npm ci --ignore-scripts --no-audit --no-fund
npm ci --prefix server --ignore-scripts --no-audit --no-fund
npm test
npm run build
npm run typecheck
node scripts/smoke.mjs guide
