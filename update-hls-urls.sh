#!/bin/bash

echo "🔄 Updating All HLS URLs to MediaPackage v2"
echo "==========================================="

OLD_URL="65cde150f5cd45339957c6f5ea728a35"
NEW_URL="7a386436029e4d89990f9b02d6b12619"

echo "🔍 Searching for files with old HLS URL..."
FILES=$(grep -r "$OLD_URL" . --exclude-dir=node_modules --exclude-dir=.git --exclude="*.sh" -l)

echo "📝 Files to update:"
echo "$FILES"

echo ""
echo "🔄 Updating files..."

for file in $FILES; do
    if [ -f "$file" ]; then
        echo "   Updating: $file"
        sed -i '' "s/$OLD_URL/$NEW_URL/g" "$file"
    fi
done

echo ""
echo "✅ All HLS URLs updated to MediaPackage v2!"
echo ""
echo "📋 New HLS URL:"
echo "https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/$NEW_URL/index.m3u8"