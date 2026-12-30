#!/usr/bin/env bash
# PR Newswire Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/prnewswire/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.prnewswire.com/news-releases/entering-into-exclusive-negotiations-with-pigment-shareholders-sap-to-acquire-pigment-to-deliver-autonomous-enterprise-planning-302973412.html
