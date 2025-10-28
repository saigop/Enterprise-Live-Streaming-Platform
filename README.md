# 🎬 Enterprise Live Streaming Platform

A comprehensive, enterprise-grade live streaming platform built on AWS infrastructure, supporting unlimited concurrent streams, real-time analytics, and multi-event management.

## ✨ Features

- **🎯 Multi-Stream Architecture**: Unlimited concurrent live streams
- **📅 Event Management**: Organize streams by events/conferences  
- **📊 Real-time Analytics**: Comprehensive viewer and engagement tracking
- **🎥 Professional Embeds**: Customer-ready iframe integration
- **📹 VOD Support**: Video on demand with progress tracking
- **💰 Cost Optimization**: Smart resource management and billing
- **🔐 Enterprise Security**: Authentication, authorization, and access control

## 🏗️ Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   OBS Studio    │───▶│   AWS MediaLive   │───▶│ AWS MediaPackage│
│  (RTMP Input)   │    │  (Live Encoding)  │    │  (HLS Output)   │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                                         │
                                                         ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Web Frontend  │◀───│   Backend API    │◀───│   CloudFront    │
│ (React Dashboard)│    │ (Node.js/Express)│    │ (CDN Delivery)  │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- AWS CLI configured
- AWS CDK installed globally: `npm install -g aws-cdk`

### 1. Clone and Install
```bash
git clone <repository-url>
cd streaming-platform

# Install backend dependencies
cd backend && npm install

# Install frontend dependencies  
cd ../frontend && npm install

# Install infrastructure dependencies
cd ../infrastructure && npm install
```

### 2. Deploy AWS Infrastructure
```bash
cd infrastructure
cdk bootstrap
cdk deploy
```

### 3. Configure Backend
```bash
cd backend
cp .env.example .env
# Edit .env with your AWS credentials and CDK outputs
```

### 4. Start Services
```bash
# Start backend (Terminal 1)
cd backend && npm start

# Start frontend (Terminal 2)  
cd frontend && npm start
```

### 5. Access Application
- **Frontend**: http://localhost:3000
- **Login**: `testuser` / `TestPass123!` (development mode)

## 📁 Project Structure

```
streaming-platform/
├── backend/                 # Node.js Backend API
│   ├── src/
│   │   ├── routes/         # API endpoints
│   │   ├── models/         # Data models
│   │   ├── middleware/     # Authentication
│   │   └── server.js       # Main server
│   └── package.json
├── frontend/               # React Frontend
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── contexts/       # React contexts
│   │   └── App.js          # Main app
│   └── package.json
├── infrastructure/         # AWS CDK
│   ├── lib/
│   │   └── streaming-stack.ts
│   └── package.json
└── docs/                   # Documentation
```

## 🎯 Use Cases

### Conference Streaming
```
Event: "Tech Conference 2024"
├── Main Stage (1080p, 5000 Kbps)
├── Workshop A (720p, 2500 Kbps)
└── Workshop B (720p, 2500 Kbps)
```

### Sports Events
```
Event: "Basketball Championship"  
├── Court 1 - Finals (1080p, 5000 Kbps)
├── Court 2 - Semi-Finals (720p, 3000 Kbps)
└── Court 3 - Quarter-Finals (720p, 2500 Kbps)
```

## 💰 Cost Structure

- **Per Stream**: ~$2.41/hour when active
- **Development Mode**: $0/hour (mock URLs)
- **Storage**: ~$0.023/GB/month
- **CDN**: ~$0.085/GB data transfer

## 🔧 Development vs Production

### Development Mode (Default)
- Mock RTMP URLs for testing
- No AWS costs
- Full platform functionality
- Perfect for development

### Production Mode  
- Real AWS MediaLive/MediaPackage
- Actual RTMP streaming
- Works with OBS Studio
- AWS costs apply

Switch modes by updating `USE_REAL_AWS` in backend/.env

## 📚 Documentation

- **[CDK Deployment Guide](docs/CDK-DEPLOYMENT-GUIDE.md)** - Deploy infrastructure
- **[Complete Documentation](docs/COMPLETE-PROJECT-DOCUMENTATION.md)** - Full technical docs
- **[RTMP URLs Guide](docs/RTMP-URLS-EXPLAINED.md)** - Development vs production

## 🎬 Key Features

### Multi-Stream Management
- Create events with multiple streams
- Independent RTMP endpoints per stream
- Real-time status monitoring
- Start/stop streams individually

### Analytics Dashboard
- Live viewer counts
- Watch duration tracking
- Engagement metrics
- Historical analytics

### Professional Embeds
- Customer-ready iframe codes
- Responsive design
- Fullscreen support
- Mobile optimized

## 🔐 Security

- JWT-based authentication
- AWS IAM roles and policies
- CORS protection
- Input validation
- Rate limiting

## 🚀 Deployment

### AWS Infrastructure
```bash
cd infrastructure
cdk deploy
```

### Application Deployment
- **Frontend**: Deploy to AWS Amplify, Vercel, or Netlify
- **Backend**: Deploy to AWS ECS, Lambda, or EC2
- **Database**: Use AWS RDS or DynamoDB for production

## 🧪 Testing

```bash
# Backend tests
cd backend && npm test

# Frontend tests  
cd frontend && npm test
```

## 📞 Support

- Check documentation in `/docs`
- Review troubleshooting guides
- AWS support for infrastructure issues

## 📄 License

MIT License - see LICENSE file for details

---

**Enterprise-grade live streaming platform ready for production deployment!** 🎉