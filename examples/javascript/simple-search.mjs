// Google Maps API: simple search (/v1/google-maps/simple-search).
// Node.js 18+:  API_KEY=sk_live_... node simple-search.mjs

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
