<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=euronext-scraper"><img src="images/banner.png" alt="Euronext Scraper API by Piloterr – scrape Euronext data as JSON" width="100%"></a>
</p>

# Euronext Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Euronext Scraper API** lets you extract public data from Euronext as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Euronext History API** — Get daily open, high, low, close, volume and adjusted close of a Euronext instrument over a date range, for backtests, charts and reporting.
- **Euronext Product API** — Get the last price, currency, daily change and market of a Euronext instrument from its ISIN or page URL, for watchlists and portfolio tracking.
- **Euronext Search API** — Search Euronext instruments by company name or ISIN and get their ISIN, venue code and page URL, to find the right listing before reading prices.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Euronext History API](#euronext-history-api) | `/v2/euronext/history` | 100 | Get daily open, high, low, close, volume and adjusted close of a Euronext instrument over a date range, for backtests, charts and reporting. |
| [Euronext Product API](#euronext-product-api) | `/v2/euronext/product` | 100 | Get the last price, currency, daily change and market of a Euronext instrument from its ISIN or page URL, for watchlists and portfolio tracking. |
| [Euronext Search API](#euronext-search-api) | `/v2/euronext/search` | 100 | Search Euronext instruments by company name or ISIN and get their ISIN, venue code and page URL, to find the right listing before reading prices. |

## Table of contents

- [How it works](#how-it-works)
- [Euronext History API](#euronext-history-api)
- [Euronext Product API](#euronext-product-api)
- [Euronext Search API](#euronext-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Euronext History API

Get daily open, high, low, close, volume and adjusted close of a Euronext instrument over a date range, for backtests, charts and reporting.

`GET | POST https://api.piloterr.com/v2/euronext/history` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | ISIN, ISIN-MIC id, or instrument URL on live.euronext.com. |
| `start_date` | string | — | First session date, YYYY-MM-DD. Defaults to 30 days before end_date. The range cannot exceed 800 days. |
| `end_date` | string | — | Last session date, YYYY-MM-DD. Defaults to today. |
| `page` | number | — | Page number, from 1 to 1000. |
| `per_page` | number | — | Rows per page, from 1 to 100. Defaults to 20. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/euronext/history",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "FR0000120271-XPAR",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EuronextHistory = {
  id?: string;
  url?: string;
  isin?: string;
  results?: {
    low?: number;
    date?: string;
    high?: number;
    open?: number;
    close?: number;
    volume?: number;
    adjusted_close?: number;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "FR0000120271-XPAR",
});

const response = await fetch(`https://api.piloterr.com/v2/euronext/history?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EuronextHistory;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/euronext/history
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "FR0000120271-XPAR"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "NL0000235190-XPAR",
  "url": "https://live.euronext.com/fr/product/equities/NL0000235190-XPAR",
  "isin": "NL0000235190",
  "results": [
    {
      "low": 209.95,
      "date": "2026-12-24",
      "high": 211.1,
      "open": 211,
      "close": 210.2,
      "volume": 159343,
      "adjusted_close": 210.2
    },
    {
      "low": 207.9,
      "date": "2026-12-23",
      "high": 211.2,
      "open": 208.5,
      "close": 210.35,
      "volume": 692502,
      "adjusted_close": 210.35
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 3,
    "total_pages": 6,
    "total_results": 18
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | ISIN-MIC id of the instrument. |
| `url` | string | Instrument page on live.euronext.com. |
| `isin` | string | ISIN of the instrument. |
| `results[]` | object[] | One row per trading session: date, open, high, low, close, volume and adjusted_close. |
| `results[].low` | number |  |
| `results[].date` | string |  |
| `results[].high` | number |  |
| `results[].open` | integer |  |
| `results[].close` | number |  |
| `results[].volume` | integer |  |
| `results[].adjusted_close` | number |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, which is null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Euronext Product API

Get the last price, currency, daily change and market of a Euronext instrument from its ISIN or page URL, for watchlists and portfolio tracking.

`GET | POST https://api.piloterr.com/v2/euronext/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | ISIN, ISIN-MIC id, or instrument URL on live.euronext.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/euronext/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "FR0000121014",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EuronextProduct = {
  id?: string;
  mic?: string;
  url?: string;
  isin?: string;
  name?: string;
  price?: number;
  change?: number;
  market?: string;
  volume?: number;
  currency?: string;
  price_display?: string;
  change_display?: string;
  change_percent?: number;
};

const params = new URLSearchParams({
  "query": "FR0000121014",
});

const response = await fetch(`https://api.piloterr.com/v2/euronext/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EuronextProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/euronext/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "FR0000121014"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "FR0000121014-XPAR",
  "mic": "XPAR",
  "url": "https://live.euronext.com/fr/product/equities/FR0000121014-XPAR",
  "isin": "FR0000121014",
  "name": "LVMH",
  "price": 374.3,
  "change": 1.1,
  "market": "Euronext Paris",
  "volume": null,
  "currency": "EUR",
  "price_display": "374,30 €",
  "change_display": "+1,10 (+0,29%)",
  "change_percent": 0.29
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | ISIN-MIC id of the instrument. |
| `mic` | string | Venue code, such as XPAR for Euronext Paris. |
| `url` | string | Instrument page on live.euronext.com. |
| `isin` | string | ISIN of the instrument. |
| `name` | string | Instrument name shown on the quote page. |
| `price` | number | Last price. |
| `change` | number | Price change since the previous session, negative when the price fell. |
| `market` | string | Market name shown on the quote page. |
| `volume` | number | Always null: the quote header does not publish it. |
| `currency` | string | Currency code: EUR, USD or GBP. |
| `price_display` | string | Last price as written on the French page, with its symbol. |
| `change_display` | string | Change and percentage as written on the page. |
| `change_percent` | number | Size of the change in percent, without a minus sign. |

## Euronext Search API

Search Euronext instruments by company name or ISIN and get their ISIN, venue code and page URL, to find the right listing before reading prices.

`GET | POST https://api.piloterr.com/v2/euronext/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Company or instrument name, ISIN, or a live.euronext.com URL. |
| `page` | number | — | Page number, from 1 to 1000. |
| `per_page` | number | — | Results per page, from 1 to 20. Defaults to 10. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/euronext/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "worldline",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EuronextSearch = {
  results?: {
    id?: string;
    mic?: string;
    url?: string;
    isin?: string;
    name?: string;
    market?: unknown;
    currency?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "worldline",
});

const response = await fetch(`https://api.piloterr.com/v2/euronext/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EuronextSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/euronext/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "worldline"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "NL0000235190-BGEM",
      "mic": "BGEM",
      "url": "https://live.euronext.com/fr/product/equities/NL0000235190-BGEM",
      "isin": "NL0000235190",
      "name": "AIRBUS",
      "market": null,
      "currency": null
    },
    {
      "id": "NL0000235190-ETLX",
      "mic": "ETLX",
      "url": "https://live.euronext.com/fr/product/equities/NL0000235190-ETLX",
      "isin": "NL0000235190",
      "name": "AIRBUS",
      "market": null,
      "currency": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 3,
    "total_pages": 4,
    "total_results": 12
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Matching instruments: id, isin, name, mic, url, and market and currency, which are null. |
| `results[].id` | string |  |
| `results[].mic` | string |  |
| `results[].url` | string |  |
| `results[].isin` | string |  |
| `results[].name` | string |  |
| `results[].market` | null |  |
| `results[].currency` | null |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, which is null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | History | Product | Search |
|---|---|---|---|
| cURL (Bash) | [`history`](examples/curl/history.sh) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`history`](examples/php/history.php) | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`history`](examples/csharp/History.cs) | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`history`](examples/go/history.go) | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`history`](examples/java/HistoryExample.java) | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`history`](examples/ruby/history.rb) | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`history`](examples/nodejs/history.mjs) | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Euronext plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Euronext?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/euronext/history` **100**, `/v2/euronext/product` **100**, `/v2/euronext/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper) for plans.

### What data does the Euronext API return?

Each endpoint returns structured JSON: **Euronext History** — `id`, `url`, `isin`, `results[]`, `results[].low`, `results[].date`; **Euronext Product** — `id`, `mic`, `url`, `isin`, `name`, `price`; **Euronext Search** — `results[]`, `results[].id`, `results[].mic`, `results[].url`, `results[].isin`, `results[].name`.

### How do I paginate Euronext results?

Use the `page` parameter and keep requesting while the response indicates more results.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=euronext-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=euronext-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=euronext-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Euronext is a trademark of its respective owner. This repository is not affiliated with or endorsed by Euronext. Examples are released under the MIT license.</sub>
