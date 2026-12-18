#!/usr/bin/env bash
# Automobile.tn Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/automobiletn/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565
