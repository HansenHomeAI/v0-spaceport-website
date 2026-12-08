#!/bin/sh
# Publish the rename-fixed spaces pages to R2. NOT run by the migration lane: needs Gabriel's go.
# Requires: wrangler logged in to the Spaceport Cloudflare account; spcprt.com already serving
# /assets/shared-icons/ (this branch merged and deployed).
set -eu
cd "$(dirname "$0")"
curl -sf -o /dev/null https://spcprt.com/assets/shared-icons/FigmaSVGButtons/NorthOutline.svg \
  || { echo "spcprt.com does not serve /assets/shared-icons yet: merge + deploy first"; exit 1; }
for slug in forest-creek-nux edgewood-farm-nux cromwell-island-nux; do
  npx wrangler r2 object put "spaces-viewers/models/$slug/index.html" --remote \
    --file "$slug/index.html" --content-type "text/html; charset=utf-8"
done
