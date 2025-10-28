# 📁 Project File Structure Guide

## 🗂️ **Complete File Organization**

```
live-streaming-platform/
│
├── 📄 PROJECT-DOCUMENTATION.md      # 📚 Complete project documentation
├── 📄 DEPLOYMENT-CHECKLIST.md       # ✅ Step-by-step deployment guide
├── 📄 FILE-STRUCTURE.md             # 📁 This file - project navigation
├── 📄 README.md                     # 🏠 Main project overview
├── 📄 package.json                  # 📦 Root package configuration
│
├── 📁 backend/                      # 🔧 Node.js Express API Server
│   ├── 📁 src/
│   │   ├── 📁 config/
│   │   │   └── 📄 aws.js            # ☁️ AWS SDK configuration
│   │   ├── 📁 middleware/
│   │   │   └── 📄 auth.js           # 🔐 JWT authentication middleware
│   │   ├── 📁 routes/
│   │   │   ├── 📄 auth.js           # 👤 User login/register endpoints
│   │   │   ├── 📄 streams.js        # 🎥 Stream management endpoints
│   │   │   └── 📄 vod.js            # 📹 Video-on-demand endpoints
│   │   └── 📄 server.js             # 🚀 Express server entry point
│   ├── 📄 .env                      # 🔑 Environment variables (secrets)
│   ├── 📄 .env.example              # 📋 Environment template
│   └── 📄 package.json              # 📦 Backend dependencies
│
├── 📁 frontend/                     # 🎨 React Web Application
│   ├── 📁 public/
│   │   └── 📄 index.html            # 🌐 HTML template
│   ├── 📁 src/
│   │   ├── 📁 components/
│   │   │   ├── 📄 Login.js          # 🔑 Login/Register form
│   │   │   ├── 📄 Dashboard.js      # 🏠 Main user dashboard
│   │   │   ├── 📄 CostDashboard.js  # 💰 Cost monitoring widget
│   │   │   ├── 📄 StreamPlayer.js   # 📺 Live stream video player
│   │   │   ├── 📄 VODPlayer.js      # 🎬 Video-on-demand player
│   │   │   └── 📄 VideoPlayer.js    # 🎥 Video.js wrapper component
│   │   ├── 📁 contexts/
│   │   │   └── 📄 AuthContext.js    # 🔐 React authentication context
│   │   ├── 📄 App.js                # ⚛️ Main React application
│   │   ├── 📄 App.css               # 🎨 Application styles
│   │   └── 📄 index.js              # 🚀 React entry point
│   ├── 📄 .env                      # ⚙️ Frontend environment variables
│   ├── 📄 .env.example              # 📋 Frontend environment template
│   └── 📄 package.json              # 📦 Frontend dependencies
│
├── 📁 infrastructure/               # ☁️ AWS CDK Infrastructure as Code
│   ├── 📁 bin/
│   │   └── 📄 streaming-app.ts      # 🚀 CDK application entry point
│   ├── 📁 lib/
│   │   └── 📄 streaming-stack.ts    # 🏗️ AWS resources definition
│   ├── 📄 cdk.json                  # ⚙️ CDK configuration
│   ├── 📄 tsconfig.json             # 📝 TypeScript configuration
│   └── 📄 package.json              # 📦 CDK dependencies
│
├── 📁 scripts/                      # 🛠️ Utility Scripts & Tools
│   ├── 📄 start-dev.sh              # 🚀 Development environment startup
│   ├── 📄 test-streaming.js         # 🔍 Stream status checker
│   ├── 📄 diagnose-streaming.js     # 🩺 Streaming diagnostics tool
│   ├── 📄 check-stream-status.js    # 📡 HLS endpoint status checker
│   ├── 📄 network-troubleshooting.sh # 🌐 Network connectivity tests
│   └── 📄 fix-aws-credentials.sh    # 🔧 AWS credentials helper
│
├── 📁 documentation/                # 📚 Project Documentation
│   ├── 📄 DEPLOYMENT.md             # 🚀 Deployment instructions
│   ├── 📄 TROUBLESHOOTING.md        # 🔧 Problem-solving guide
│   ├── 📄 COST-OPTIMIZATION.md      # 💰 Cost management strategies
│   ├── 📄 OBS-SETUP-GUIDE.md        # 🎥 OBS Studio configuration
│   ├── 📄 LIVE-STREAMING-READY.md   # ✅ Go-live checklist
│   └── 📄 CURRENT-STATUS.md         # 📊 Current project status
│
├── 📁 config/                       # ⚙️ Configuration Files
│   ├── 📄 medialive-channel-config.json # 📺 MediaLive channel setup
│   ├── 📄 obs-troubleshooting.md    # 🎥 OBS troubleshooting guide
│   └── 📄 test-different-urls.md    # 🔗 RTMP URL format options
│
└── 📁 logs/                         # 📝 Application Logs (created at runtime)
    ├── 📄 backend.log               # 🔧 Backend server logs
    ├── 📄 streaming.log             # 📺 Streaming activity logs
    └── 📄 errors.log                # ❌ Error logs
```

---

## 🎯 **Key Files for Different Tasks**

### **🚀 Getting Started**
1. **📄 PROJECT-DOCUMENTATION.md** - Complete project overview
2. **📄 DEPLOYMENT-CHECKLIST.md** - Step-by-step setup guide
3. **📄 README.md** - Quick start instructions

### **⚙️ Configuration**
1. **📄 backend/.env** - AWS credentials and backend config
2. **📄 frontend/.env** - Frontend API and AWS config
3. **📄 infrastructure/cdk.json** - CDK deployment settings

### **🏗️ Infrastructure (CDK)**
1. **📄 infrastructure/lib/streaming-stack.ts** - AWS resources definition
2. **📄 infrastructure/bin/streaming-app.ts** - CDK app entry point
3. **📄 infrastructure/package.json** - CDK dependencies

### **🔧 Backend Development**
1. **📄 backend/src/server.js** - Main server file
2. **📄 backend/src/routes/streams.js** - Stream management API
3. **📄 backend/src/config/aws.js** - AWS SDK configuration

### **🎨 Frontend Development**
1. **📄 frontend/src/App.js** - Main React app
2. **📄 frontend/src/components/Dashboard.js** - User dashboard
3. **📄 frontend/src/components/CostDashboard.js** - Cost monitoring

### **🛠️ Debugging & Testing**
1. **📄 scripts/test-streaming.js** - Check if stream is live
2. **📄 scripts/diagnose-streaming.js** - Comprehensive diagnostics
3. **📄 TROUBLESHOOTING.md** - Common issues and solutions

### **🎥 Streaming Setup**
1. **📄 OBS-SETUP-GUIDE.md** - OBS Studio configuration
2. **📄 config/medialive-channel-config.json** - MediaLive settings
3. **📄 scripts/network-troubleshooting.sh** - Network tests

---

## 🔍 **Quick Navigation Commands**

### **Find Specific Files**
```bash
# Find all configuration files
find . -name "*.json" -o -name "*.env*"

# Find all documentation
find . -name "*.md"

# Find all JavaScript/TypeScript files
find . -name "*.js" -o -name "*.ts" -o -name "*.jsx"

# Find all AWS-related files
grep -r "aws" --include="*.js" --include="*.ts" .
```

### **Project Structure Commands**
```bash
# View project structure
tree -I 'node_modules|.git|build|dist'

# Count lines of code
find . -name "*.js" -o -name "*.ts" -o -name "*.jsx" | xargs wc -l

# Find large files
find . -type f -size +1M -not -path "./node_modules/*"
```

---

## 📋 **File Purposes Quick Reference**

| File Type | Purpose | Examples |
|-----------|---------|----------|
| **📄 .js/.ts** | Application logic | `server.js`, `App.js`, `streaming-stack.ts` |
| **📄 .json** | Configuration | `package.json`, `cdk.json`, `medialive-config.json` |
| **📄 .env** | Environment variables | `backend/.env`, `frontend/.env` |
| **📄 .md** | Documentation | `README.md`, `DEPLOYMENT.md` |
| **📄 .css** | Styling | `App.css` |
| **📄 .sh** | Shell scripts | `start-dev.sh`, `network-troubleshooting.sh` |

---

## 🎯 **Most Important Files to Know**

### **🔥 Critical Files (Don't Delete!)**
1. **📄 infrastructure/lib/streaming-stack.ts** - Defines all AWS resources
2. **📄 backend/src/server.js** - Main backend server
3. **📄 frontend/src/App.js** - Main frontend application
4. **📄 backend/.env** - Contains AWS credentials and secrets
5. **📄 config/medialive-channel-config.json** - Streaming configuration

### **📚 Essential Documentation**
1. **📄 PROJECT-DOCUMENTATION.md** - Complete project guide
2. **📄 DEPLOYMENT-CHECKLIST.md** - Deployment steps
3. **📄 TROUBLESHOOTING.md** - Problem solving
4. **📄 OBS-SETUP-GUIDE.md** - Streaming setup

### **🛠️ Useful Utilities**
1. **📄 scripts/test-streaming.js** - Test if streaming works
2. **📄 scripts/start-dev.sh** - Start development environment
3. **📄 scripts/diagnose-streaming.js** - Debug streaming issues

---

**💡 Pro Tip**: Bookmark this file structure guide for quick navigation through your live streaming platform project!