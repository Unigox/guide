#!/usr/bin/env bash
# Build the Guide in a clean, pinned public renderer checkout. No deployment credentials.
set -euo pipefail
cd "$(dirname "$0")/.."
engine=252d438e2a19b59fa2ff2ac97e8e1b1464208712
work=${1:?pass a new output directory outside site/}
[[ "$work" == /* && "$work" != "$PWD/site" && "$work" != "$PWD/site/"* ]]
[[ -d site/content/guide && ! -L site && ! -L site/content && ! -L site/content/guide ]]
other=$(find site/content/guide ! -type d ! -type f -print -quit)
if [[ -n "$other" ]]; then
  echo "Only regular files and directories are allowed in the Guide." >&2
  exit 1
fi

mkdir "$work"
git -C "$work" init --quiet
git -C "$work" fetch --no-tags --quiet --depth=1 https://github.com/Unigox/api-guides.git "$engine"
git -C "$work" checkout --quiet --detach FETCH_HEAD
[[ "$(git -C "$work" rev-parse HEAD)" == "$engine" ]]
target="$work/site/content/guide"
[[ ! -e "$target" && ! -L "$target" ]]
cp -R site/content/guide "$target"

cd "$work/site"
export DOCS_SPACE=guide NEXT_TELEMETRY_DISABLED=1
npm ci --ignore-scripts --no-audit --no-fund
npm ci --prefix server --ignore-scripts --no-audit --no-fund
npm test
npm run build
npm run typecheck
node scripts/smoke.mjs guide
