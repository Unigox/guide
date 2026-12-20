# Unigox Guide

The public source for [guide.unigox.com](https://guide.unigox.com). This is the product guide for using Unigox. Developers integrating the API should use [Unigox/api-guides](https://github.com/Unigox/api-guides).

## Propose a change

1. Edit the appropriate Markdown file under [site/content/guide](site/content/guide). Keep the first heading as the page title. Prefer existing URLs and headings so bookmarks keep working.
2. Add screenshots under `site/content/guide/media/` and reference them as `![Description](/media/file-name.png)`. Never include real customer data, credentials, personal identifiers or account balances.
3. For a new page, add its slug and group to `navigation.json`. Keep historical headings in `anchors.json`. A moved article also needs a redirect in the shared renderer.
4. Open a pull request and check the rendered article, images and links before merging. Changes to this public repository, including draft PRs, are visible to everyone.

The existing GitBook site stays live during migration. A source change here does not edit the GitBook space or change DNS.
