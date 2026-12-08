// Texas New Liquor Licenses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New package stores in Harris and Travis counties this month
const run = await client.actor('Turboextract/texas-new-liquor-licenses').call({
    "issuedWithinDays": 30,
    "licenseTypes": [
        "package store"
    ],
    "counties": [
        "Harris",
        "Travis"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.tradeName, item.licenseTypeName, item.city);
}
