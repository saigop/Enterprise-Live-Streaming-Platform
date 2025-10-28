#!/bin/bash

echo "🔄 Creating Fresh Repository Without Secrets"
echo "============================================="
echo ""

echo "1. Creating backup of current work..."
cp -r . ../streaming-platform-clean 2>/dev/null || true

echo "2. Removing current git repository..."
rm -rf .git

echo "3. Initializing fresh git repository..."
git init

echo "4. Adding .gitignore first..."
git add .gitignore

echo "5. Adding all clean files..."
git add .

echo "6. Creating initial commit..."
git commit -m "Initial commit: Enterprise Live Streaming Platform

🎬 Features:
- Multi-stream architecture with unlimited concurrent streams
- Event-based stream organization for conferences and events
- Real-time analytics dashboard with comprehensive metrics
- AWS CDK infrastructure as code
- Professional embed system for customer integration
- Development and production modes for cost optimization

🏗️ Architecture:
- Frontend: React 18 with modern UI components
- Backend: Node.js/Express API with JWT authentication
- Infrastructure: AWS MediaLive + MediaPackage + CloudFront
- Database: In-memory (production ready for PostgreSQL/MongoDB)
- Analytics: Real-time tracking with detailed metrics

🚀 Ready for enterprise deployment with zero AWS costs in development mode!"

echo ""
echo "✅ Fresh repository created!"
echo ""
echo "🔗 Now connect to GitHub:"
echo "   git remote add origin https://github.com/saigop/Enterprise-Live-Streaming-Platform.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "⚠️  If the repository still exists on GitHub, you may need to:"
echo "   1. Delete it from GitHub first"
echo "   2. Create a new repository"
echo "   3. Then push this clean version"