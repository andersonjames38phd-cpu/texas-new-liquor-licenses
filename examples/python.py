"""Texas New Liquor Licenses - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New bars and restaurants from the last 7 days
run = client.actor("Turboextract/texas-new-liquor-licenses").call(run_input={
    "issuedWithinDays": 7,
    "licenseTypes": [
        "bar",
        "restaurant"
    ],
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("tradeName"), item.get("licenseTypeName"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
