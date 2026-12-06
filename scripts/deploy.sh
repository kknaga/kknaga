#!/usr/bin/env bash
set -euo pipefail

next build
wrangler deploy "$@"

# A Wrangler dry run or an alternate deployment target does not publish this site.
for arg in "$@"; do
  case "$arg" in
    --dry-run|--dry-run=true|--env|--env=*|-e|-e=*|--config|--config=*|-c|-c=*|--name|--name=*|--routes|--routes=*) exit 0 ;;
  esac
done

exec cloudflare-purge-cache kknaga.com
