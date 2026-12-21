# Unigox Guide

The public source for [guide.unigox.com](https://guide.unigox.com). This is the product guide for using Unigox. Developers integrating the API should use [Unigox/api-guides](https://github.com/Unigox/api-guides).

Contributors and coding agents: start with [AGENTS.md](AGENTS.md).

## Propose a change

1. Edit the appropriate Markdown file under [site/content/guide](site/content/guide). Keep the first heading as the page title. Prefer existing URLs and headings so bookmarks keep working.
2. Add screenshots under `site/content/guide/media/` and reference them as `![Description](/media/file-name.png)`. Never include real customer data, credentials, personal identifiers or account balances.
3. For a new page, add its slug and group to `navigation.json`. Keep historical headings in `anchors.json`. A moved article also needs a redirect in the shared renderer.
4. Open a pull request and check the rendered article, images and links before merging. Changes to this public repository, including draft PRs, are visible to everyone.

This repository is the source for the live product guide. Publish through the main build below, not through GitBook.

## Preview and verify

Use Git, Bash, Node 24 and npm. From the repository root, choose a fresh directory:

```sh
preview=$(mktemp -d)
bash scripts/verify.sh "$preview/renderer"
node "$preview/renderer/site/server/index.mjs" "$preview/renderer/site/out"
```

Use the local address printed by the server. Stop with Ctrl+C. The build always uses a new directory, so uncommitted changes to the articles are included without editing the original files. Use a fresh path for the next build.

The same script runs on pull requests and pushes to `main`. It checks out the public `api-guides` renderer at the exact revision in [scripts/verify.sh](scripts/verify.sh), stages the Guide articles there, checks links against both inventories, and builds only the Guide. The Actions artifact contains the static site; preview it with the matching reviewed server. The Guide does not deploy Developers or the main website.

To pick up a shared layout or renderer update, test its exact commit here and update the pin in a reviewed PR. Do not follow a moving branch. Keep API changes in [the Developers repository](https://github.com/Unigox/api-guides).

## Publication

PRs produce previews only. After the checks pass on `main`, Actions publishes a static `site.tar.gz` under `docs-<commit>` as a GitHub prerelease. It contains only the Guide export. The hosting service deploys the current main revision, not a moving renderer branch. The previous working site stays available on build failure. Check [revision.txt](https://guide.unigox.com/revision.txt) against the full commit SHA. Retry from **Actions → Build product guide** on main. Inspect any interrupted draft release and remove only the incomplete draft before retrying. The server runtime is deployed separately; no server or GitBook credentials are needed here.
