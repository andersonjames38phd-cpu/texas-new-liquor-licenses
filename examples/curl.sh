#!/usr/bin/env bash
# Texas New Liquor Licenses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~texas-new-liquor-licenses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New bars and restaurants from the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 7,
    "licenseTypes": [
      "bar",
      "restaurant"
    ],
    "maxResults": 200
  }'

# 2. New package stores in Harris and Travis counties this month (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 30,
    "licenseTypes": [
      "package store"
    ],
    "counties": [
      "Harris",
      "Travis"
    ],
    "maxResults": 200
  }'

# 3. New breweries, wineries and distilleries this quarter (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 90,
    "tiers": [
      "Manufacturing"
    ],
    "maxResults": 100
  }'
