# Deployment Guide

## Prerequisites

1. **AWS CLI configured** with appropriate permissions
2. **Node.js 18+** installed
3. **AWS CDK** installed globally: `npm install -g aws-cdk`

## Step 1: Deploy Infrastructure

```bash
cd infrastructure
npm install
npm run build
cdk bootstrap  # Only needed once per AWS account/region
cdk deploy
```

Note the output values from the CDK deployment - you'll need them for configuration.

## Step 2: Configure Backend

```bash
cd backend
cp .env.example .env
# Edit .env with values from CDK output
npm install
```

Update your `.env` file with:
- `COGNITO_USER_POOL_ID` from CDK output
- `COGNITO_CLIENT_ID` from CDK output  
- `S3_VOD_BUCKET` from CDK output
- Generate a secure `JWT_SECRET`

## Step 3: Configure Frontend

```bash
cd frontend
cp .env.example .env
# Edit .env with your backend URL
npm install
```

## Step 4: Set Up MediaLive and MediaPackage

### Create MediaLive Input

```bash
aws medialive create-input \
  --name "rtmp-input" \
  --type "RTMP_PUSH" \
  --input-security-groups "your-security-group-id"
```

### Create MediaLive Channel

```bash
aws medialive create-channel \
  --name "live-channel" \
  --channel-class "SINGLE_PIPELINE" \
  --input-specification Resolution=HD,MaximumBitrate=MAX_20_MBPS,Codec=AVC \
  --destinations '[{
    "Id": "destination1",
    "MediaPackageSettings": {
      "ChannelId": "your-mediapackage-channel-id"
    }
  }]'
```

## Step 5: Start Services

### Start Backend
```bash
cd backend
npm start
```

### Start Frontend (in another terminal)
```bash
cd frontend
npm start
```

## Step 6: RTMP Streaming Setup

Use OBS Studio or similar software to stream to:
- **Server**: `rtmp://your-medialive-input-url/live`
- **Stream Key**: Your channel ID

## Production Deployment

### Backend (AWS Lambda + API Gateway)
```bash
# Install Serverless Framework
npm install -g serverless

# Deploy backend as Lambda functions
cd backend
serverless deploy
```

### Frontend (S3 + CloudFront)
```bash
cd frontend
npm run build

# Upload to S3 bucket
aws s3 sync build/ s3://your-frontend-bucket --delete

# Invalidate CloudFront cache
aws cloudfront create-invalidation --distribution-id YOUR_DISTRIBUTION_ID --paths "/*"
```

## Security Considerations

1. **Enable HTTPS** for all endpoints
2. **Configure CORS** properly for production domains
3. **Set up WAF** rules for API protection
4. **Enable CloudTrail** for audit logging
5. **Use IAM roles** with minimal permissions
6. **Enable S3 bucket encryption**

## Monitoring

1. **CloudWatch Logs** for application logs
2. **CloudWatch Metrics** for performance monitoring
3. **AWS X-Ray** for distributed tracing
4. **MediaLive/MediaPackage metrics** for streaming health

## Troubleshooting

### Common Issues

1. **CORS errors**: Check API Gateway CORS configuration
2. **Authentication failures**: Verify Cognito configuration
3. **Stream not playing**: Check MediaPackage endpoint URLs
4. **S3 access denied**: Verify IAM permissions

### Useful Commands

```bash
# Check MediaLive channel status
aws medialive describe-channel --channel-id YOUR_CHANNEL_ID

# List MediaPackage channels
aws mediapackage list-channels

# Check S3 bucket contents
aws s3 ls s3://your-vod-bucket --recursive
```