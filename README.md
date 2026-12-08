# Texas New Liquor Licenses: New Bars, Restaurants and Stores from TABC

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/texas-new-liquor-licenses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20license-brightgreen)](#pricing)

**Export every new Texas Alcoholic Beverage Commission license and permit with trade name, owner, license type, tier, food and beverage certificate flag, status, original issue date, expiration date, address, city, county, ZIP and mailing address.** Filter by date, license type, tier, city, county, ZIP or keyword. No API key.

TABC issued 504 new permanent licenses and permits in the last 30 days: 179 mixed beverage permits for bars and restaurants, 93 wine and beer retailer permits and 94 package store permits. 165 of them come with a food and beverage certificate, which marks a restaurant. Houston led with 45, then Dallas with 27.

**Try it now →** [apify.com/Turboextract/texas-new-liquor-licenses](https://apify.com/Turboextract/texas-new-liquor-licenses)

---

## Why this exists

- TABC publishes every license in one large open data file with cryptic type codes.
- Finding the new ones means sorting hundreds of thousands of rows by original issue date.
- One-off event permits are mixed in with real bars, restaurants and stores.
- Distributors, suppliers and insurers need new venues in one clean sheet every week.

---

## Who this is for

- **Beer, wine and spirits distributors** opening new accounts
- **Restaurant and bar suppliers**: POS, glassware, ice, linens, kitchen equipment
- **Insurance agents** writing liquor liability policies
- **Payroll, staffing and accounting firms** serving hospitality
- **Local marketers** pitching new venues before they open

---

## What you get

```json
{
  "tradeName": "Cap'T Loui Plano",
  "owner": "Loui Plano TX LLC",
  "licenseId": "200214231",
  "licenseType": "MB",
  "licenseTypeName": "Mixed Beverage Permit",
  "tier": "Retail",
  "foodAndBeverageCertificate": true,
  "status": "Active",
  "originalIssueDate": "2026-12-05",
  "expirationDate": "2028-12-04",
  "address": "6809 N Central Expy",
  "city": "Plano",
  "county": "Collin",
  "zip": "75023",
  "mapUrl": "https://www.google.com/maps/search/?api=1&query=6809%20N%20Central%20Expy%2C%20Plano%2C%20TX%2C%2075023"
}
```

The sample is shortened. Rows also include subordinate permits, current issue date, mailing address and the TABC master file ID.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[TABC open data on data.texas.gov] --> C[Newest licenses first] --> D[Clean rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Issued within days**, like 7.
3. Add **License types**, like `bar`, and **Cities**, like `Houston`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~texas-new-liquor-licenses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"issuedWithinDays": 7, "licenseTypes": ["bar", "restaurant"], "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/texas-new-liquor-licenses").call(run_input={"issuedWithinDays": 30, "counties": ["Harris", "Travis"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["tradeName"], row["licenseTypeName"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `issuedWithinDays` | 7 | Licenses first issued in the last N days |
| `licenseTypes` | – | bar, restaurant, package store, winery, brewery, distillery, wholesaler or TABC codes |
| `tiers` | – | Retail, Manufacturing, Distribution or Other |
| `cities` | – | City names |
| `counties` | – | County names |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the trade name or owner |
| `includeTemporary` | false | Also include one-off event permits |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per license delivered.** 1,000 licenses cost $2.

| Option | 1,000 licenses |
|---|---|
| **Texas New Liquor Licenses** | **$2** |
| Paid liquor license lead lists | $100s per month |
| Searching the TABC public inquiry by hand | hours every week |

---

## Common use cases

- **Distributor prospecting**: every new bar, restaurant and package store in your territory
- **Opening alerts**: a weekly list of venues that are about to open
- **Liquor liability insurance** leads with address and owner
- **Market maps**: new licenses by county, city and type
- **Datasets**: Texas hospitality openings for research or AI

---

## Tips for best results

- Schedule a daily run with **Issued within days** at 1 to catch new venues first.
- Use `bar` for on-premise venues and `off premise` for stores.
- Combine with Texas New Businesses to get the sales tax permit for the same venue.

---

## Pairs well with

- [Texas New Businesses](https://apify.com/Turboextract/texas-new-sales-tax-permits): new Texas sales tax permits
- [New York New Liquor Licenses](https://apify.com/Turboextract/new-york-new-liquor-licenses): new SLA licenses in New York
- [US City New Businesses](https://apify.com/Turboextract/us-city-new-businesses): new business licenses in US cities

---

## FAQ

**Do I need a key?** No. The actor reads TABC license data from the Texas open data portal.

**How fresh is the data?** TABC updates the file daily.

**What counts as new?** A license whose original issue date falls in your window. Renewals keep their original date, so they are not repeated.

**Are phone numbers or emails included?** No. The TABC file does not publish them.

**Why are event permits hidden?** Temporary permits for festivals and fundraisers are not lasting businesses. Turn on Include temporary event permits to see them.

---

## SEO keywords

Texas new liquor licenses, TABC license list, new bars Texas, new restaurants Texas, Texas mixed beverage permit list, liquor license leads Texas, TABC open data export, Houston new bars, Austin new restaurants list

---

## Support

- Actor page: https://apify.com/Turboextract/texas-new-liquor-licenses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
