#!/usr/bin/env bash
# Static export → Cloudflare Pages project "didnthappen-web" (custom domain didnthappen.onarika.net).
# Needs CLOUDFLARE_API_TOKEN / CLOUDFLARE_ACCOUNT_ID in env (or a logged-in wrangler).
set -euo pipefail
cd "$(dirname "$0")/.."
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || { echo "deploy: must run on main"; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "deploy: working tree is dirty"; exit 1; }
echo "deploy: HEAD $(git rev-parse --short HEAD)"
rm -rf out
STATIC_EXPORT=1 npx next build
cp cloudflare/_headers out/_headers
./scripts/verify-ads-txt.sh
cd cloudflare
npx wrangler pages deploy ../out --project-name didnthappen-web --branch main
