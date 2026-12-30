#!/usr/bin/env bash
# Euronext History API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./history.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/euronext/history" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=FR0000120271-XPAR
