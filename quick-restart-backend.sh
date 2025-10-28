#!/bin/bash

echo "🔄 Quick Backend Restart"
echo "======================="

# Kill any existing processes
echo "1. Killing existing processes..."
pkill -f "node src/server.js" 2>/dev/null || true
pkill -f "npm start" 2>/dev/null || true

# Wait a moment
sleep 2

# Check if port is free
echo "2. Checking port 3001..."
if lsof -i :3001 >/dev/null 2>&1; then
    echo "⚠️  Port 3001 still in use, force killing..."
    lsof -ti:3001 | xargs kill -9 2>/dev/null || true
    sleep 1
fi

# Start the backend in background
echo "3. Starting backend..."
cd backend

# Start with timeout to prevent hanging
timeout 10s node src/server.js &
BACKEND_PID=$!

# Wait a moment and check if it started
sleep 3

if kill -0 $BACKEND_PID 2>/dev/null; then
    echo "✅ Backend started successfully (PID: $BACKEND_PID)"
    
    # Test if it's responding
    if curl -s http://localhost:3001/health >/dev/null 2>&1; then
        echo "✅ Backend is responding to requests"
    else
        echo "⚠️  Backend started but not responding yet"
    fi
else
    echo "❌ Backend failed to start"
    echo "Checking for errors..."
    
    # Try to start with error output
    echo "Attempting to start with error output:"
    node src/server.js
fi