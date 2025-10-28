# Troubleshooting Guide

## Common Errors and Solutions

### Backend Errors

#### 1. "Cannot find module 'jsonwebtoken'"
**Solution**: Install dependencies
```bash
cd backend
npm install
```

#### 2. "AWS SDK version mismatch"
**Error**: Mixing AWS SDK v2 and v3
**Solution**: Use only AWS SDK v3 (already fixed in package.json)

#### 3. "JWT_SECRET is not defined"
**Solution**: Create and configure .env file
```bash
cd backend
cp .env.example .env
# Edit .env and add a secure JWT_SECRET
```

#### 4. "Cannot connect to AWS services"
**Solution**: Configure AWS credentials
```bash
aws configure
# Or set environment variables:
export AWS_ACCESS_KEY_ID=your_key
export AWS_SECRET_ACCESS_KEY=your_secret
export AWS_REGION=us-east-1
```

### Frontend Errors

#### 1. "Module not found: Can't resolve 'video.js'"
**Solution**: Install frontend dependencies
```bash
cd frontend
npm install
```

#### 2. "Network Error" when calling API
**Solution**: Check if backend is running and CORS is configured
- Backend should be running on http://localhost:3001
- Check REACT_APP_API_URL in frontend/.env

#### 3. "Failed to fetch" errors
**Solution**: Update API URL in frontend/.env
```bash
REACT_APP_API_URL=http://localhost:3001/api
```

### Infrastructure Errors

#### 1. "CDK command not found"
**Solution**: Install AWS CDK globally
```bash
npm install -g aws-cdk
```

#### 2. "Unable to resolve AWS account"
**Solution**: Configure AWS CLI
```bash
aws configure
cdk bootstrap
```

## Quick Start Commands

### Start Development Environment
```bash
# Make the script executable and run
chmod +x start-dev.sh
./start-dev.sh
```

### Manual Start
```bash
# Terminal 1 - Backend
cd backend
npm install
npm start

# Terminal 2 - Frontend  
cd frontend
npm install
npm start
```

### Deploy Infrastructure
```bash
cd infrastructure
npm install
cdk deploy
```

## Environment Variables Check

### Backend (.env)
```bash
# Required variables
PORT=3001
JWT_SECRET=your_secure_secret_here
AWS_REGION=us-east-1

# AWS Service Configuration (from CDK output)
COGNITO_USER_POOL_ID=us-east-1_xxxxxxxxx
COGNITO_CLIENT_ID=xxxxxxxxxxxxxxxxxxxxxxxxxx
S3_VOD_BUCKET=streaming-vod-123456789012-us-east-1
```

### Frontend (.env)
```bash
REACT_APP_API_URL=http://localhost:3001/api
```

## Testing Connectivity

### Test Backend Health
```bash
curl http://localhost:3001/health
# Should return: {"status":"OK","timestamp":"..."}
```

### Test Frontend
- Open http://localhost:3000
- Should show login page

## Common Port Issues

If ports 3000 or 3001 are in use:

### Change Backend Port
```bash
# In backend/.env
PORT=3002
```

### Change Frontend Port
```bash
# In frontend/.env
PORT=3001
```

## AWS Services Setup

### 1. Create MediaLive Input
```bash
aws medialive create-input \
  --name "streaming-rtmp-input" \
  --type "RTMP_PUSH" \
  --destinations '[{"StreamName": "live"}]'
```

### 2. Create MediaPackage Channel
```bash
aws mediapackage create-channel \
  --id "streaming-channel" \
  --description "Live streaming channel"
```

### 3. Create HLS Endpoint
```bash
aws mediapackage create-origin-endpoint \
  --channel-id "streaming-channel" \
  --id "hls-endpoint" \
  --manifest-name "index" \
  --hls-package '{"SegmentDurationSeconds":6,"PlaylistWindowSeconds":60}'
```

## Debug Mode

### Enable Debug Logging
```bash
# Backend - add to .env
DEBUG=streaming:*
NODE_ENV=development

# Frontend - add to .env
REACT_APP_DEBUG=true
```

### Check Logs
```bash
# Backend logs
tail -f backend/logs/app.log

# Frontend console
# Open browser dev tools (F12) -> Console tab
```

## Still Having Issues?

1. **Check Node.js version**: `node --version` (should be 18+)
2. **Clear npm cache**: `npm cache clean --force`
3. **Delete node_modules**: `rm -rf node_modules && npm install`
4. **Check AWS permissions**: Ensure your AWS user has MediaLive, MediaPackage, S3, and Cognito permissions
5. **Verify AWS region**: All services should be in the same region

## Getting Help

If you're still experiencing issues, please share:
1. The exact error message
2. Your Node.js version (`node --version`)
3. Your operating system
4. The command you ran when the error occurred