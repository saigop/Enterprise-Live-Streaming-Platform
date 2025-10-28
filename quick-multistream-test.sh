#!/bin/bash

echo "🔍 Quick Multi-Stream API Test"
echo ""

# Test multistream endpoint
echo "Testing /api/multistream/events endpoint..."
RESPONSE=$(curl -s -w "%{http_code}" http://localhost:3001/api/multistream/events)
HTTP_CODE="${RESPONSE: -3}"
BODY="${RESPONSE%???}"

echo "HTTP Status: $HTTP_CODE"
echo "Response: $BODY"

if [ "$HTTP_CODE" = "401" ]; then
    echo "✅ Endpoint exists and requires authentication (expected)"
elif [ "$HTTP_CODE" = "404" ]; then
    echo "❌ Endpoint not found - multistream routes not loaded"
else
    echo "⚠️  Unexpected response code: $HTTP_CODE"
fi

echo ""
echo "Testing if multistream routes file exists..."
if [ -f "backend/src/routes/multistream.js" ]; then
    echo "✅ multistream.js file exists"
else
    echo "❌ multistream.js file missing"
fi

echo ""
echo "Checking backend server logs for errors..."
echo "Backend PID: $(pgrep -f 'node src/server.js')"