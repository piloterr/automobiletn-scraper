<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=automobiletn-scraper"><img src="images/banner.png" alt="Automobile.tn Scraper API by Piloterr – scrape Automobile.tn data as JSON" width="100%"></a>
</p>

# Automobile.tn Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Automobile.tn Scraper API** lets you extract public data from Automobile.tn as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Automobile.tn Ad API** — Get the price, year, mileage, gearbox, fuel, seller and photos of one used-car ad on Automobile.tn, Tunisia, from its URL.
- **Automobile.tn Search API** — Search used cars on Automobile.tn by keyword or listing URL, with price in dinars, year, mileage, gearbox, fuel, location and seller.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Automobile.tn Ad API](#automobiletn-ad-api) | `/v2/automobiletn/ad` | 100 | Get the price, year, mileage, gearbox, fuel, seller and photos of one used-car ad on Automobile.tn, Tunisia, from its URL. |
| [Automobile.tn Search API](#automobiletn-search-api) | `/v2/automobiletn/search` | 100 | Search used cars on Automobile.tn by keyword or listing URL, with price in dinars, year, mileage, gearbox, fuel, location and seller. |

## Table of contents

- [How it works](#how-it-works)
- [Automobile.tn Ad API](#automobiletn-ad-api)
- [Automobile.tn Search API](#automobiletn-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Automobile.tn Ad API

Get the price, year, mileage, gearbox, fuel, seller and photos of one used-car ad on Automobile.tn, Tunisia, from its URL.

`GET | POST https://api.piloterr.com/v2/automobiletn/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL or path of a used-car ad on automobile.tn. A keyword or a listing page returns 400. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/automobiletn/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutomobileTnAd = {
  id?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  brand?: string;
  color?: string;
  image?: string;
  model?: string;
  price?: number;
  images?: string[];
  gearbox?: string;
  currency?: string;
  location?: string;
  body_type?: string;
  condition?: string;
  mileage_km?: number;
  description?: unknown;
  price_label?: string;
  seller_name?: string;
  fiscal_power?: string;
  transmission?: string;
  price_display?: string;
  registered_on?: string;
  mileage_display?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565",
});

const response = await fetch(`https://api.piloterr.com/v2/automobiletn/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutomobileTnAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/automobiletn/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "133565",
  "url": "https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565",
  "fuel": "Hybride léger essence",
  "name": "Mercedes-Benz Classe C AMG + 180 1.5 i 16V EQ Boost 9G-TRONIC 170 cv Boîte auto",
  "year": 2023,
  "brand": "Mercedes-Benz",
  "color": "Gris anthracite",
  "image": "https://catalogue.automobile.tn/max/2026/12/133565_max.jpeg?t=1797528333",
  "model": "Mercedes-Benz Classe C",
  "price": 150000,
  "images": [
    "https://catalogue.automobile.tn/max/2026/12/133565_max.jpeg?t=1797528333"
  ],
  "gearbox": "Automatique",
  "currency": "TND",
  "location": "Tunis",
  "body_type": "Berline",
  "condition": "used",
  "mileage_km": 50000,
  "description": null,
  "price_label": "Bon prix",
  "seller_name": "example",
  "fiscal_power": "9 cv",
  "transmission": "Propulsion",
  "price_display": "150 000 DT",
  "registered_on": "2023-09-30",
  "mileage_display": "50 000 km"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number from the URL. |
| `url` | string | Address of the ad. |
| `fuel` | string | Fuel. |
| `name` | string | Title of the ad. |
| `year` | integer | Model year. |
| `brand` | string | Make. |
| `color` | string | Colour. |
| `image` | string | Main photo URL. |
| `model` | string | Model. |
| `price` | integer | Asking price in Tunisian dinars. |
| `images` | string[] | Photo URLs. |
| `gearbox` | string | Gearbox. |
| `currency` | string | TND when a price is given. |
| `location` | string | Place shown in the page title. |
| `body_type` | string | Body type. |
| `condition` | string | used, or null. |
| `mileage_km` | integer | Mileage in kilometres. |
| `description` | null | Ad text without the phone numbers. |
| `price_label` | string | Price rating shown by the site. |
| `seller_name` | string | Seller name, when shown. |
| `fiscal_power` | string | Fiscal power. |
| `transmission` | string | Driven wheels. |
| `price_display` | string | Price with DT. |
| `registered_on` | string | First registration date. |
| `mileage_display` | string | Mileage with unit. |

## Automobile.tn Search API

Search used cars on Automobile.tn by keyword or listing URL, with price in dinars, year, mileage, gearbox, fuel, location and seller.

`GET | POST https://api.piloterr.com/v2/automobiletn/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or the URL of an Automobile.tn used-car listing page. An ad URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/automobiletn/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "mercedes",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutomobileTnSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    gearbox?: string;
    currency?: string;
    location?: string;
    mileage_km?: number;
    price_label?: string;
    seller_name?: string;
    fiscal_power?: string;
    transmission?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "mercedes",
});

const response = await fetch(`https://api.piloterr.com/v2/automobiletn/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutomobileTnSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/automobiletn/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "mercedes"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "133565",
      "url": "https://automobile.tn/fr/occasion/mercedes-benz/classe-c/133565",
      "fuel": "Hybride",
      "name": "Mercedes-Benz Classe C AMG +",
      "year": 2023,
      "image": "https://catalogue.automobile.tn/max/2026/12/133565_max.jpeg?t=1797528333",
      "price": 150000,
      "gearbox": "Automatique",
      "currency": "TND",
      "location": "Tunis",
      "mileage_km": 50000,
      "price_label": "Bon prix",
      "seller_name": "example",
      "fiscal_power": "9 cv",
      "transmission": "Propulsion",
      "price_display": "150 000 DT",
      "mileage_display": "50 000 km"
    }
  ],
  "pagination": {
    "next": "https://automobile.tn/fr/occasion/2",
    "page": 1,
    "per_page": 12,
    "total_pages": 153,
    "total_results": 1834
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, location, year, mileage_km, mileage_display, gearbox, fuel, transmission, fiscal_power, image, s |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].gearbox` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].mileage_km` | integer |  |
| `results[].price_label` | string |  |
| `results[].seller_name` | string |  |
| `results[].fiscal_power` | string |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (ads returned), total_results, total_pages and next (URL of the following page or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Automobile.tn plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Automobile.tn?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/automobiletn/ad` **100**, `/v2/automobiletn/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper) for plans.

### What data does the Automobile.tn API return?

Each endpoint returns structured JSON: **Automobile.tn Ad** — `id`, `url`, `fuel`, `name`, `year`, `brand`; **Automobile.tn Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=automobiletn-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=automobiletn-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=automobiletn-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Automobile.tn is a trademark of its respective owner. This repository is not affiliated with or endorsed by Automobile.tn. Examples are released under the MIT license.</sub>
