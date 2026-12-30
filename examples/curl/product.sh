#!/usr/bin/env bash
# Euronext Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/euronext/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=FR0000121014
