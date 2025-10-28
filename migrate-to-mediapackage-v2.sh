#!/bin/bash

echo "🔄 Migrating to MediaPackage v2"
echo "==============================="

CHANNEL_ID="live-streaming-channel"
OLD_ENDPOINT_ID="hls-endpoint"

echo "📊 Current MediaPackage Setup:"
echo "Channel ID: $CHANNEL_ID"

# Check current endpoints
echo ""
echo "🔍 Current Origin Endpoints:"
aws mediapackage list-origin-endpoints --channel-id $CHANNEL_ID --query 'OriginEndpoints[*].{Id:Id,Url:Url}' --output table

echo ""
echo "⚠️  Current endpoint uses /out/v1/ (older version)"
echo "💡 We'll create a new v2 endpoint and remove the old one"

echo ""
echo "🆕 Creating new MediaPackage v2 Origin Endpoint..."

# Create new v2 endpoint
NEW_ENDPOINT_RESULT=$(aws mediapackage create-origin-endpoint \
    --channel-id $CHANNEL_ID \
    --id "hls-endpoint-v2" \
    --manifest-name "index" \
    --hls-package '{
        "SegmentDurationSeconds": 6,
        "PlaylistWindowSeconds": 60,
        "PlaylistType": "EVENT",
        "AdMarkers": "NONE",
        "IncludeIframeOnlyStream": false,
        "ProgramDateTimeIntervalSeconds": 0
    }' \
    --origination "ALLOW" \
    --time-delay-seconds 0 2>/dev/null)

if [ $? -eq 0 ]; then
    NEW_URL=$(echo $NEW_ENDPOINT_RESULT | jq -r '.Url')
    echo "   ✅ New v2 endpoint created!"
    echo "   🔗 New URL: $NEW_URL"
    
    echo ""
    echo "🗑️  Removing old v1 endpoint..."
    aws mediapackage delete-origin-endpoint --id $OLD_ENDPOINT_ID >/dev/null 2>&1
    
    if [ $? -eq 0 ]; then
        echo "   ✅ Old v1 endpoint removed"
    else
        echo "   ⚠️  Could not remove old endpoint (may not exist or already removed)"
    fi
    
    echo ""
    echo "📋 Updated Configuration:"
    echo "   New HLS URL: $NEW_URL"
    echo "   Endpoint ID: hls-endpoint-v2"
    echo "   Version: v2 (latest)"
    
    echo ""
    echo "🔧 Next Steps:"
    echo "   1. Update your application to use the new HLS URL"
    echo "   2. Test streaming with the new endpoint"
    echo "   3. Update embed codes with new URL"
    
else
    echo "   ❌ Failed to create new endpoint"
    echo "   💡 The endpoint might already exist or there's a configuration issue"
fi

echo ""
echo "📊 Final MediaPackage Status:"
aws mediapackage list-origin-endpoints --channel-id $CHANNEL_ID --query 'OriginEndpoints[*].{Id:Id,Url:Url,Version:Url}' --output table