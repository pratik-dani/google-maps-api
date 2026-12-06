"""Google Maps API: simple search (/v1/google-maps/simple-search).

    pip install requests
    API_KEY=sk_live_... python simple_search.py
"""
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
