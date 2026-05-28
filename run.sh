#!/bin/bash
# run.sh - Script to start both frontend and backend

echo "🚀 PPU AI Chatbot - Startup Script"
echo "===================================="

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it first."
    exit 1
fi

echo "✓ Node.js version: $(node --version)"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed."
    exit 1
fi

echo "✓ npm version: $(npm --version)"

# Start Backend
echo ""
echo "📦 Starting Backend Server..."
cd backend
npm install 2>/dev/null || true
npm run dev &
BACKEND_PID=$!
echo "✓ Backend started (PID: $BACKEND_PID)"

# Wait for backend to be ready
echo "⏳ Waiting for backend to be ready..."
sleep 3

# Start Frontend
echo ""
echo "🎨 Starting Frontend Server..."
cd ..
npm install 2>/dev/null || true
npm run dev &
FRONTEND_PID=$!
echo "✓ Frontend started (PID: $FRONTEND_PID)"

echo ""
echo "════════════════════════════════════════"
echo "✅ Both servers are running!"
echo "════════════════════════════════════════"
echo ""
echo "📱 Frontend: http://localhost:5173"
echo "🔌 Backend:  http://localhost:5000"
echo "📚 API:      http://localhost:5000/api"
echo ""
echo "Press Ctrl+C to stop both servers"
echo ""

# Wait for both processes
wait $BACKEND_PID $FRONTEND_PID
