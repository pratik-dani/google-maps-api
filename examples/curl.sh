#!/usr/bin/env bash
# Every Google Maps endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Advanced Search
curl -s "https://api.perceptlayer.com/v1/google-maps/advanced-search?query=coffee+shops+in+Berlin&zoom=13&lat=52.52&lon=13.405&limit=5&hl=en&gl=de" -H "X-API-Key: $API_KEY"

# Autocomplete
curl -s "https://api.perceptlayer.com/v1/google-maps/autocomplete?q=bakery" -H "X-API-Key: $API_KEY"

# Business Details
curl -s "https://api.perceptlayer.com/v1/google-maps/business-details?business_id=0x8640b88f75b395a3%3A0x8771a1c312c0bd48" -H "X-API-Key: $API_KEY"

# Directions
curl -s "https://api.perceptlayer.com/v1/google-maps/directions?origin=New+York%2C+NY&destination=Boston%2C+MA" -H "X-API-Key: $API_KEY"

# Photo Meta
curl -s "https://api.perceptlayer.com/v1/google-maps/photo-meta?data_id=AF1QipM6vCx1fWKoyaAEmCprTigHENoJXKYA8Zja1Ti1" -H "X-API-Key: $API_KEY"

# Photos
curl -s "https://api.perceptlayer.com/v1/google-maps/photos?business_id=0x8640b88f75b395a3%3A0x8771a1c312c0bd48" -H "X-API-Key: $API_KEY"

# Popular Times
curl -s "https://api.perceptlayer.com/v1/google-maps/popular-times?business_id=0x8640b88f75b395a3%3A0x8771a1c312c0bd48" -H "X-API-Key: $API_KEY"

# Posts
curl -s "https://api.perceptlayer.com/v1/google-maps/posts?data_id=0x89c259a61c75684f%3A0x79d31adb123348d2&hl=en&gl=us" -H "X-API-Key: $API_KEY"

# Review
curl -s "https://api.perceptlayer.com/v1/google-maps/review?review_id=Ci9DQUlRQUNvZENodHljRjlvT25kVUxXTmpaamhNWjFac016WTVSMjlqUVRCb1VYYxAB&business_id=0x60188b88b7d8f7ab%3A0x2133080e9923eaac" -H "X-API-Key: $API_KEY"

# Reviews
curl -s "https://api.perceptlayer.com/v1/google-maps/reviews?business_id=0x60188b88b7d8f7ab%3A0x2133080e9923eaac" -H "X-API-Key: $API_KEY"

# Simple Search
curl -s "https://api.perceptlayer.com/v1/google-maps/simple-search?query=restaurants+in+new+york" -H "X-API-Key: $API_KEY"
