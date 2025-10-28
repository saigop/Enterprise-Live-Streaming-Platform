# 🎥 Live Streaming Platform - Complete Project Documentation

## 📋 **Project Overview**

A complete live streaming platform built with AWS services, supporting:
- **RTMP live streaming** via AWS MediaLive
- **HLS video delivery** via AWS MediaPackage
- **User authentication** with AWS Cognito
- **Video-on-demand** storage in S3
- **Web dashboard** with React frontend
- **Cost optimization** features
- **Scalable architecture** for production deployment

---

## 🏗️ **Project Structure**

```
live-streaming-platform/
├── 📁 backend/                    # Node.js Express API
│   ├── 📁 src/
│   │   ├── 📁 config/
│   │   │   └── aws.js             # AWS SDK configuration
│   │   ├── 📁 middleware/
│   │   │   └── auth.js            # JWT authentication middleware
│   │   ├── 📁 routes/
│   │   │   ├── auth.js            # User authentication routes
│   │   │   ├── streams.js         # Stream management routes
│   │   │   └── vod.js             # Video-on-demand routes
│   │   └── server.js              # Express server entry point
│   ├── .env                       # Environment variables (AWS credentials)
│   ├── .env.example               # Environment template
│   └── package.json               # Backend dependencies
│
├── 📁 frontend/                   # React web application
│   ├── 📁 public/
│   │   └── index.html             # HTML template
│   ├── 📁 src/
│   │   ├── 📁 components/
│   │   │   ├── Login.js           # Login/Register component
│   │   │   ├── Dashboard.js       # Main dashboard
│   │   │   ├── CostDashboard.js   # Cost monitoring component
│   │   │   ├── StreamPlayer.js    # Live stream player
│   │   │   ├── VODPlayer.js       # Video-on-demand player
│   │   │   └── VideoPlayer.js     # Video.js wrapper component
│   │   ├── 📁 contexts/
│   │   │   └── AuthContext.js     # React authentication context
│   │   ├── App.js                 # Main React app
│   │   ├── App.css                # Application styles
│   │   └── index.js               # React entry point
│   ├── .env                       # Frontend environment variables
│   ├── .env.example               # Frontend environment template
│   └── package.json               # Frontend dependencies
│
├── 📁 infrastructure/             # AWS CDK Infrastructure as Code
│   ├── 📁 bin/
│   │   └── streaming-app.ts       # CDK app entry point
│   ├── 📁 lib/
│   │   └── streaming-stack.ts     # CDK stack definition
│   ├── cdk.json                   # CDK configuration
│   ├── tsconfig.json              # TypeScript configuration
│   └── package.json               # CDK dependencies
│
├── 📁 documentation/              # Project documentation
│   ├── README.md                  # Main project README
│   ├── DEPLOYMENT.md              # Deployment instructions
│   ├── TROUBLESHOOTING.md         # Troubleshooting guide
│   ├── COST-OPTIMIZATION.md       # Cost optimization strategies
│   ├── OBS-SETUP-GUIDE.md         # OBS Studio configuration
│   └── LIVE-STREAMING-READY.md    # Go-live checklist
│
├── 📁 scripts/                   # Utility scripts
│   ├── start-dev.sh              # Development environment startup
│   ├── test-streaming.js         # Stream status checker
│   ├── diagnose-streaming.js     # Streaming diagnostics
│   ├── check-stream-status.js    # HLS endpoint checker
│   └── network-troubleshooting.sh # Network connectivity tests
│
├── 📁 config/                    # Configuration files
│   ├── medialive-channel-config.json # MediaLive channel configuration
│   └── obs-troubleshooting.md    # OBS troubleshooting guide
│
└── package.json                  # Root package.json (workspace management)
```

---

## 🚀 **Technology Stack**

### **Backend**
- **Runtime**: Node.js 18+
- **Framework**: Express.js
- **Authentication**: JWT + AWS Cognito
- **AWS SDK**: v3 (latest)
- **Dependencies**:
  - `express` - Web framework
  - `jsonwebtoken` - JWT handling
  - `@aws-sdk/client-*` - AWS service clients
  - `cors` - Cross-origin requests
  - `helmet` - Security headers
  - `dotenv` - Environment variables

### **Frontend**
- **Framework**: React 18
- **Routing**: React Router v6
- **HTTP Client**: Axios
- **Video Player**: Video.js with HLS support
- **Styling**: CSS3 with responsive design
- **Dependencies**:
  - `react` & `react-dom` - React framework
  - `react-router-dom` - Client-side routing
  - `axios` - HTTP requests
  - `video.js` - Video player
  - `hls.js` - HLS streaming support

### **Infrastructure**
- **IaC**: AWS CDK (TypeScript)
- **Compute**: AWS Lambda (production)
- **Storage**: Amazon S3
- **Streaming**: AWS MediaLive + MediaPackage
- **CDN**: Amazon CloudFront
- **Authentication**: Amazon Cognito
- **Monitoring**: CloudWatch

---

## 🔧 **AWS Resources Created**

### **Core Services**
| Service | Resource ID | Purpose |
|---------|-------------|---------|
| **Cognito User Pool** | `us-east-1_nkOV7Yzgn` | User authentication |
| **Cognito Client** | `428uig3gu1k422sarc38e2er9l` | App authentication |
| **S3 Bucket** | `streaming-vod-962000089622-us-east-1-*` | VOD storage |
| **CloudFront Distribution** | `d2kgk8d5x40kqz.cloudfront.net` | Content delivery |

### **Streaming Infrastructure**
| Service | Resource ID | Purpose |
|---------|-------------|---------|
| **MediaLive Input** | `3609819` | RTMP ingestion |
| **MediaLive Channel** | `216017` | Stream processing |
| **MediaPackage Channel** | `live-streaming-channel` | HLS packaging |
| **MediaPackage Endpoint** | `hls-endpoint` | HLS delivery |

### **Security & Access**
| Service | Resource | Purpose |
|---------|----------|---------|
| **IAM Role** | `MediaLiveRole` | MediaLive permissions |
| **IAM Role** | `MediaPackageRole` | MediaPackage permissions |
| **Security Group** | `9222314` | RTMP access control |

---

## 🛠️ **Installation & Setup**

### **Prerequisites**
- Node.js 18+ installed
- AWS CLI configured with credentials
- AWS CDK installed globally: `npm install -g aws-cdk`
- Git for version control

### **1. Clone & Install**
```bash
# Clone the repository
git clone <repository-url>
cd live-streaming-platform

# Install all dependencies
npm install                    # Root dependencies
cd backend && npm install      # Backend dependencies
cd ../frontend && npm install  # Frontend dependencies
cd ../infrastructure && npm install # CDK dependencies
```

### **2. Configure Environment**
```bash
# Backend configuration
cd backend
cp .env.example .env
# Edit .env with your AWS credentials and configuration

# Frontend configuration
cd ../frontend
cp .env.example .env
# Edit .env with API URL and AWS configuration
```

### **3. Deploy Infrastructure**
```bash
cd infrastructure
cdk bootstrap                  # One-time setup
cdk deploy                     # Deploy AWS resources
```

### **4. Start Development**
```bash
# Option 1: Use startup script
./start-dev.sh

# Option 2: Manual startup
# Terminal 1 - Backend
cd backend && npm start

# Terminal 2 - Frontend
cd frontend && npm start
```

---

## 🌐 **Environment Variables**

### **Backend (.env)**
```bash
# Server Configuration
PORT=3001
NODE_ENV=development

# AWS Configuration
AWS_REGION=us-east-1
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key

# Cognito Configuration
COGNITO_USER_POOL_ID=us-east-1_nkOV7Yzgn
COGNITO_CLIENT_ID=428uig3gu1k422sarc38e2er9l

# S3 Configuration
S3_VOD_BUCKET=streaming-vod-962000089622-us-east-1-*

# JWT Configuration
JWT_SECRET=your_secure_jwt_secret

# MediaLive/MediaPackage
MEDIAPACKAGE_ROLE_ARN=arn:aws:iam::*:role/StreamingStack-MediaPackageRole*
MEDIALIVE_ROLE_ARN=arn:aws:iam::*:role/StreamingStack-MediaLiveRole*
```

### **Frontend (.env)**
```bash
# API Configuration
REACT_APP_API_URL=http://localhost:3001/api

# AWS Configuration
REACT_APP_AWS_REGION=us-east-1
REACT_APP_COGNITO_USER_POOL_ID=us-east-1_nkOV7Yzgn
REACT_APP_COGNITO_CLIENT_ID=428uig3gu1k422sarc38e2er9l
```

---

## 📡 **Streaming Configuration**

### **RTMP Input Settings**
- **Server**: `rtmp://98.89.188.174:1935`
- **Stream Key**: `live`
- **Protocol**: RTMP (not RTMPS)
- **Authentication**: None

### **HLS Output**
- **URL**: `https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8`
- **Format**: HLS (HTTP Live Streaming)
- **Segments**: 6 seconds
- **Playlist Window**: 60 seconds

### **OBS Studio Configuration**
```
Service: Custom...
Server: rtmp://98.89.188.174:1935
Stream Key: live
Use authentication: ❌

Output Settings:
- Video Bitrate: 1000-2000 Kbps
- Audio Bitrate: 128 Kbps
- Encoder: Software (x264)

Video Settings:
- Base Resolution: 1280x720
- Output Resolution: 1280x720
- FPS: 30
```

---

## 🔐 **Authentication & Security**

### **User Authentication Flow**
1. User registers/logs in via frontend
2. Cognito validates credentials
3. Backend generates JWT token
4. Frontend stores token for API requests
5. Protected routes require valid JWT

### **API Security**
- JWT token validation on protected endpoints
- CORS configuration for frontend domain
- Helmet.js for security headers
- AWS IAM roles with minimal permissions

### **Stream Security**
- User-specific stream URLs with tokens
- Time-limited access tokens (2 hours)
- S3 signed URLs for VOD content
- MediaPackage endpoint access control

---

## 💰 **Cost Management**

### **Current Costs (Optimized)**
- **MediaLive**: $0/hour (idle) → $2.40/hour (streaming)
- **MediaPackage**: ~$0.01/hour (always running)
- **S3**: ~$0.023/GB storage
- **CloudFront**: ~$0.085/GB delivered
- **Cognito**: Free tier (up to 50K users)

### **Cost Optimization Features**
- Auto-stop MediaLive after 2 hours inactivity
- On-demand channel management
- Real-time cost monitoring dashboard
- Billing alerts and notifications
- Optimized video encoding settings

### **Monthly Estimates**
- **Development**: $10-25/month
- **Light Production**: $50-200/month
- **Heavy Usage**: $500-2000/month

---

## 🚀 **Production Deployment**

### **Frontend Deployment (S3 + CloudFront)**
```bash
cd frontend
npm run build
aws s3 sync build/ s3://your-frontend-bucket --delete
aws cloudfront create-invalidation --distribution-id YOUR_ID --paths "/*"
```

### **Backend Deployment (Lambda + API Gateway)**
```bash
# Using Serverless Framework
npm install -g serverless
cd backend
serverless deploy
```

### **Infrastructure Updates**
```bash
cd infrastructure
cdk diff                       # Preview changes
cdk deploy                     # Apply changes
```

---

## 🔍 **Monitoring & Debugging**

### **Health Checks**
- **Backend**: `http://localhost:3001/health`
- **Frontend**: `http://localhost:3000`
- **Stream Status**: `node check-stream-status.js`

### **Debugging Tools**
- `diagnose-streaming.js` - Comprehensive diagnostics
- `network-troubleshooting.sh` - Network connectivity tests
- `test-streaming.js --monitor` - Real-time stream monitoring

### **AWS Monitoring**
- CloudWatch metrics for MediaLive/MediaPackage
- S3 access logs
- API Gateway logs
- Cost and billing alerts

---

## 📚 **API Documentation**

### **Authentication Endpoints**
```
POST /api/auth/login          # User login
POST /api/auth/register       # User registration
```

### **Stream Management**
```
POST /api/streams/create      # Create new stream
GET  /api/streams/my-streams  # Get user streams
POST /api/streams/start-session # Start streaming session
GET  /api/streams/costs       # Get cost information
```

### **Video-on-Demand**
```
GET  /api/vod/list           # List user's VOD content
GET  /api/vod/play/:videoKey # Get signed playback URL
```

---

## 🧪 **Testing**

### **Unit Tests**
```bash
cd backend && npm test        # Backend tests
cd frontend && npm test       # Frontend tests
```

### **Integration Tests**
```bash
node test-streaming.js        # Stream connectivity
./network-troubleshooting.sh # Network tests
```

### **Load Testing**
- Use tools like Artillery or JMeter
- Test concurrent streaming sessions
- Monitor AWS service limits

---

## 🔄 **Backup & Recovery**

### **Data Backup**
- S3 versioning enabled for VOD content
- Cognito user pool backup via AWS Backup
- Infrastructure as Code (CDK) for resource recreation

### **Disaster Recovery**
- Multi-region deployment capability
- Database replication (if using RDS)
- Automated failover procedures

---

## 📈 **Scaling Considerations**

### **Horizontal Scaling**
- Multiple MediaLive channels for concurrent streams
- Load balancer for backend API
- CDN for global content delivery

### **Performance Optimization**
- Redis caching for session management
- Database connection pooling
- Optimized video encoding profiles

---

## 🤝 **Contributing**

### **Development Workflow**
1. Fork the repository
2. Create feature branch
3. Make changes with tests
4. Submit pull request
5. Code review and merge

### **Code Standards**
- ESLint for JavaScript linting
- Prettier for code formatting
- Conventional commits for git messages

---

## 📞 **Support & Troubleshooting**

### **Common Issues**
- See `TROUBLESHOOTING.md` for detailed solutions
- Check AWS service limits and quotas
- Verify network connectivity and firewall settings

### **Getting Help**
- Review documentation files
- Check AWS CloudWatch logs
- Use debugging scripts provided
- Contact AWS support for service issues

---

## 📄 **License**

MIT License - See LICENSE file for details

---

**🎉 This documentation covers the complete live streaming platform. Use it for deployment, maintenance, and scaling your application!**