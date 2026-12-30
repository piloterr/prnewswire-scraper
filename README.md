<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=prnewswire-scraper"><img src="images/banner.png" alt="PR Newswire Scraper API by Piloterr – scrape PR Newswire data as JSON" width="100%"></a>
</p>

# PR Newswire Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr PR Newswire Scraper API** lets you extract public data from PR Newswire as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **PR Newswire Article API** — Read one PR Newswire press release from its URL: headline, dates, dateline, issuing company, lead picture and the full text of the release.
- **PR Newswire Search API** — Search PR Newswire press releases by keyword or search URL: title, date, snippet, image, company and paging.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [PR Newswire Article API](#pr-newswire-article-api) | `/v2/prnewswire/article` | 100 | Read one PR Newswire press release from its URL |
| [PR Newswire Search API](#pr-newswire-search-api) | `/v2/prnewswire/search` | 100 | Search PR Newswire press releases by keyword or search URL |

## Table of contents

- [How it works](#how-it-works)
- [PR Newswire Article API](#pr-newswire-article-api)
- [PR Newswire Search API](#pr-newswire-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## PR Newswire Article API

Read one PR Newswire press release from its URL: headline, dates, dateline, issuing company, lead picture and the full text of the release.

`GET | POST https://api.piloterr.com/v2/prnewswire/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one press release on prnewswire.com (path /news-releases/ ending in the release number and .html). A keyword or a search URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/prnewswire/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.prnewswire.com/news-releases/entering-into-exclusive-negotiations-with-pigment-shareholders-sap-to-acquire-pigment-to-deliver-autonomous-enterprise-planning-302973412.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PrNewswireArticle = {
  id?: string;
  url?: string;
  body?: string;
  image?: string;
  title?: string;
  company?: string;
  dateline?: string;
  keywords?: string;
  company_url?: string;
  description?: string;
  published_at?: string;
  updated_at_iso?: string;
  published_at_iso?: string;
};

const params = new URLSearchParams({
  "query": "https://www.prnewswire.com/news-releases/entering-into-exclusive-negotiations-with-pigment-shareholders-sap-to-acquire-pigment-to-deliver-autonomous-enterprise-planning-302973412.html",
});

const response = await fetch(`https://api.piloterr.com/v2/prnewswire/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PrNewswireArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/prnewswire/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.prnewswire.com/news-releases/entering-into-exclusive-negotiations-with-pigment-shareholders-sap-to-acquire-pigment-to-deliver-autonomous-enterprise-planning-302973412.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "302973412",
  "url": "https://www.prnewswire.com/news-releases/entering-into-exclusive-negotiations-with-pigment-shareholders-sap-to-acquire-pigment-to-deliver…",
  "body": "WALLDORF, Germany and PARIS , Dec. 22, 2026 /PRNewswire/ -- SAP SE (NYSE: SAP ) and Pigment today announced they have entered exclusive d…",
  "image": "https://mmx.prnewswire.com/media/MS1166500/SAP-logo.jpg?id=OA3141606&p=facebook",
  "title": "Entering into Exclusive Negotiations with Pigment Shareholders: SAP to Acquire Pigment to Deliver Autonomous Enterprise Planning",
  "company": "SAP SE",
  "dateline": "WALLDORF, Germany and PARIS",
  "keywords": "SAP SE",
  "company_url": "https://www.prnewswire.com/news/sap-se/",
  "description": "/PRNewswire/ -- SAP SE (NYSE: SAP) and Pigment today announced they have entered exclusive discussions for SAP to acquire Pigment, an AI-…",
  "published_at": "Dec 22, 2026, 02:30 ET",
  "updated_at_iso": "2026-12-22T07:30:17Z",
  "published_at_iso": "2026-12-22T07:30:00Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Release number taken from the URL. |
| `url` | string | Canonical URL of the release. |
| `body` | string | Text of the release, paragraphs separated by a blank line. |
| `image` | string | URL of the lead picture. |
| `title` | string | Headline. |
| `company` | string | Organisation that issued the release. |
| `dateline` | string | Place named at the start of the release. |
| `keywords` | string | Keywords declared by the page. |
| `company_url` | string | PR Newswire page of that organisation. |
| `description` | string | Short summary the page gives to search engines. |
| `published_at` | string | Publication time as printed on the page. |
| `updated_at_iso` | string | Last change in ISO 8601. |
| `published_at_iso` | string | Publication time in ISO 8601. |

## PR Newswire Search API

Search PR Newswire press releases by keyword or search URL: title, date, snippet, image, company and paging.

`GET | POST https://api.piloterr.com/v2/prnewswire/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or a prnewswire.com URL whose path contains /search/. A release URL is rejected. |
| `page` | number | — | Page number, a whole number from 1. When it is 1 or omitted, a page already in a search URL is kept. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/prnewswire/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "apple",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PrNewswireSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    title?: string;
    company?: string;
    summary?: string;
    company_url?: string;
    published_at?: string;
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
  "query": "apple",
});

const response = await fetch(`https://api.piloterr.com/v2/prnewswire/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PrNewswireSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/prnewswire/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "apple"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "302975320",
      "url": "https://www.prnewswire.com/news-releases/intersignals-braid-2-5-preview-lets-users-test-whether-ai-echoes-their-opinions-302975320.html",
      "image": "https://mmx.prnewswire.com/media/MS2058819/Intersignal-Image.jpg?id=OA3144740",
      "title": "Intersignal's Braid 2.5 Preview Lets Users Test Whether AI Echoes Their Opinions",
      "company": "Intersignal",
      "summary": "Fla., Dec. 28, 2026 /PRNewswire/ -- Intersignal LLC today announced the Braid 2.5 Preview for Macs with Apple silicon. With a new feature…",
      "company_url": "https://www.prnewswire.com/news/intersignal/",
      "published_at": "Dec 28, 2026, 08:52 ET"
    },
    {
      "id": "302975040",
      "url": "https://www.prnewswire.com/news-releases/100-days-until-the-salt-lake-temple-celebration-begins-302975040.html",
      "image": "https://mmx.prnewswire.com/media/MS2058635/100-day-4.jpg?id=OA3144398",
      "title": "100 Days Until the Salt Lake Temple Celebration Begins",
      "company": "The Church of Jesus Christ of Latter-day Saints",
      "summary": "TempleSquare.org or through the Temple Square app for Apple and Android devicesOther ways to participate: Activities that do not require …",
      "company_url": "https://www.prnewswire.com/news/the-church-of-jesus-christ-of-latter__day-saints/",
      "published_at": "Dec 26, 2026, 16:26 ET"
    }
  ],
  "pagination": {
    "next": "https://www.prnewswire.com/search/news/?keyword=apple&pagesize=25&page=2",
    "page": 1,
    "per_page": 25,
    "total_pages": 138,
    "total_results": 3433
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Releases of the page: id, url, title, published_at, summary, image, company, company_url. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].title` | string |  |
| `results[].company` | string |  |
| `results[].summary` | string |  |
| `results[].company_url` | string |  |
| `results[].published_at` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the next page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — PR Newswire plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape PR Newswire?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/prnewswire/article` **100**, `/v2/prnewswire/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper) for plans.

### What data does the PR Newswire API return?

Each endpoint returns structured JSON: **PR Newswire Article** — `id`, `url`, `body`, `image`, `title`, `company`; **PR Newswire Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].title`, `results[].company`.

### How do I paginate PR Newswire results?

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=prnewswire-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=prnewswire-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=prnewswire-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>PR Newswire is a trademark of its respective owner. This repository is not affiliated with or endorsed by PR Newswire. Examples are released under the MIT license.</sub>
