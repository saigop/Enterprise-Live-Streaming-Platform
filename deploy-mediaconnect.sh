#!/bin/bash

echo "🚀 Deploying MediaConnect + MediaLive Infrastructure..."
echo "This will add MediaConnect between OBS and MediaLive for reliable streaming"

# Check if CDK is installed
if ! command -v cdk &> /dev/null; then
    echo "❌ AWS CDK not found. Installing..."
    npm install -g aws-cdk
fi

# Navigate to infrastructure directory
cd infrastructure

echo "📦 Installing dependencies..."
npm install

echo "🔧 Adding MediaConnect dependencies..."
npm install @aws-cdk/aws-mediaconnect @aws-cdk/aws-medialive @aws-cdk/aws-mediapackage

echo "🏗️  Bootstrapping CDK (if needed)..."
cdk bootstrap

echo "🔍 Checking CDK diff..."
cdk diff

echo ""
echo "⚠️  IMPORTANT: This deployment will:"
echo "   1. Create MediaConnect Flow for OBS input"
echo "   2. Create MediaLive Channel connected to MediaConnect"
echo "   3. Create MediaPackage Channel for HLS output"
echo "   4. Update CloudFront for content delivery"
echo ""
echo "💰 Cost Impact:"
echo "   - MediaConnect: ~$0.045/hour when active"
echo "   - MediaLive: ~$2.40/hour when running (existing)"
echo "   - MediaPackage: ~$0.01/hour (existing)"
echo ""

read -p "Continue with deployment? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Deploying infrastructure..."
    cdk deploy --require-approval never
    
    echo ""
    echo "✅ Deployment complete!"
    echo ""
    echo "📋 Next Steps:"
    echo "1. Get the MediaConnect ingest URL from AWS Console"
    echo "2. Update OBS Studio RTMP settings"
    echo "3. Start MediaLive channel"
    echo "4. Test streaming"
    echo ""
    echo "🔗 Check outputs above for:"
    echo "   - MediaConnect Flow ARN"
    echo "   - MediaLive Channel ID"
    echo "   - HLS Endpoint URL"
else
    echo "❌ Deployment cancelled"
fi