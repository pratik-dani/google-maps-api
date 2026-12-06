# Google Maps API

Google Maps API for places, business details, reviews, popular times, photos and directions as JSON. 12 endpoints, from 1 credit per successful call.

This repo has runnable Python, JavaScript and cURL examples for every Google Maps endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/google-maps?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/google-maps/simple-search?query=restaurants+in+new+york" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/simple-search.json`](samples/simple-search.json):

```json
{
  "items": [
    {
      "name": "Altair Restaurant NYC",
      "review_count": 1225,
      "rating": 4.8,
      "website": "https://www.altairnyc.com/",
      "domain": "altairnyc.com",
      "latitude": 40.7556565,
      "longitude": -73.9936282,
      "business_id": "0x89c2591598891521:0x4ebcde18610e64",
      "subtypes": [
        "New American restaurant",
        "Restaurant"
      ],
      "district": "Manhattan",
      "full_address": "351 W 38th St, New York, NY 10018, United States",
      "timezone": "America/New_York",
      "owner_id": "107444272980109255975",
      "owner_name": "Altair Restaurant NYC (Owner)",
      "owner_link": "https://maps.google.com/maps/contrib/107444272980109255975",
      "order_link": "https://www.google.com/maps/reserve/v/dine/c/x4b2hrHtPNo?source=pa&opi=79508299&hl=en-DK&gei=SL3Yaqu_H4THwPAPp-aPwQE&ahbb=1&sourceurl=https://www.google.com/search?tbm%3Dmap%26hl%3Den%26pb%3D!4m8!1m3!1d5000!2d11.9373824!3d57.67168!2m3!1f0!2…",
      "google_mid": "/g/11l1ncyn3_",
      "phone_numbers": [
        "+1 929-561-6131"
      ],
      "place_id": "ChIJIRWJmBVZwokRZA5hGN68TgA=",
      "photos_sample": [
        {
          "photo_id": "CIABIhBYc3BDxCaQc_uFKXR3OdWZ",
          "photo_url": "https://lh3.googleusercontent.com/grass-cs/AABkmLclIWNWEpHAS_ZfLzHbhgdk-n-vOqv2qRY9cg2EiOVnCBtZi80Si0nxJWS1y-q7erapIjJZ1lJeeR51ptN57lu8jInPLk371gnTlvHosWLJAHxRBUNaa0wp5Sus3H7K-Nm4ESp4yEDtLWrk=w86-h114-k-no",
          "photo_url_large": "https://lh5.googleusercontent.com/p/CIABIhBYc3BDxCaQc_uFKXR3OdWZ?w3024-h3024-k-no",
          "latitude": 40.75565649230674,
          "longitude": -73.99362817600482,
          "type": "photo"
        }
      ],
      "neighborhood": "Manhattan",
      "street_address_alt": "351 W 38th St",
      "street_address_full": "351 W 38th St",
  ...
```

## Endpoints

11 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Advanced Search](https://docs.perceptlayer.com/api-reference/google-maps/advanced-search?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/advanced-search` | `query`, `zoom` | [sample](samples/advanced-search.json) |
| [Autocomplete](https://docs.perceptlayer.com/api-reference/google-maps/autocomplete?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/autocomplete` | none | [sample](samples/autocomplete.json) |
| [Business Details](https://docs.perceptlayer.com/api-reference/google-maps/business-details?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/business-details` | `business_id` | [sample](samples/business-details.json) |
| [Directions](https://docs.perceptlayer.com/api-reference/google-maps/directions?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/directions` | `origin`, `destination` | [sample](samples/directions.json) |
| [Photo Meta](https://docs.perceptlayer.com/api-reference/google-maps/photo-meta?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/photo-meta` | `data_id` | [sample](samples/photo-meta.json) |
| [Photos](https://docs.perceptlayer.com/api-reference/google-maps/photos?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/photos` | `business_id` | [sample](samples/photos.json) |
| [Popular Times](https://docs.perceptlayer.com/api-reference/google-maps/popular-times?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/popular-times` | none | [sample](samples/popular-times.json) |
| [Posts](https://docs.perceptlayer.com/api-reference/google-maps/posts?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/posts` | `data_id` | [sample](samples/posts.json) |
| [Review](https://docs.perceptlayer.com/api-reference/google-maps/review?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/review` | `review_id`, `business_id` | [sample](samples/review.json) |
| [Reviews](https://docs.perceptlayer.com/api-reference/google-maps/reviews?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/reviews` | `business_id` | [sample](samples/reviews.json) |
| [Simple Search](https://docs.perceptlayer.com/api-reference/google-maps/simple-search?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api) | `GET /v1/google-maps/simple-search` | `query` | [sample](samples/simple-search.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/google-maps/simple-search?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Google Maps API returns place, review and route data as JSON through 12 endpoints.

- **Find places:** `simple-search` for a `query` such as "restaurants in new york", and `advanced-search` with a `lat`, `lon` and `zoom`. Both take `limit`, `page` and `fields`. The recorded search returns `items` with `name`, `rating`, `review_count`, `full_address`, `phone_numbers`, `website`, `latitude`, `longitude` and a `business_id`, plus `pagination` with `has_more`.
- **One place:** `business-details` and `photos` (with `page` and `limit`) by `business_id`; `posts` by `data_id`, with `next_page_token`; `photo-meta` by `data_id`, with an optional `business_id`; `popular-times` by `business_id`, `place_id` or `q`.
- **Reviews:** `reviews` by `business_id`, with `sort` (1 to 4), `search`, `limit`, `page` and `pages` (how many pages to fetch, up to 50); `review` for one `review_id` and `business_id`; `contributor-reviews` by `contributor_id`. The recorded reviews have `rating`, `review_text`, `timestamp` and `review_link`, and a `nextPage` value.
- **Directions:** `directions` from an `origin` to a `destination`, by `mode` (driving, walking, bicycling or transit). The recorded route has `distance`, `duration`, `formatted_duration` and `trips`.
- **Autocomplete:** `autocomplete` for a partial `query`.

## Examples

### Python

[`examples/python/simple_search.py`](examples/python/simple_search.py)

```python
import json
import os

import requests

params = {
    "query": "restaurants in new york",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/google-maps/simple-search",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/simple-search.mjs`](examples/javascript/simple-search.mjs)

```js
const url = new URL("https://api.perceptlayer.com/v1/google-maps/simple-search");
url.searchParams.set("query", "restaurants in new york");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Google Maps endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api).

## Use cases

- Build lists of businesses by category and area, with ratings and contact details
- Monitor new reviews and ratings for your locations or competitors
- Compare travel times between addresses by mode
- Give a local-search agent place and review data as tool calls

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api).

## FAQ

#### How much does the Google Maps API cost?

Every successful call costs one credit, except `reviews`, which costs one credit per page of reviews it fetches, up to 50 pages a call. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### How do I get the reviews for a place?

Find the place with `simple-search`, take its `business_id` from the result, and call `reviews` with it. Use `sort` and `search` to narrow them down.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=google-maps-api).
