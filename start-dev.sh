#!/bin/bash

echo "🚀 Starting WebSellTool Development Environment..."

echo ""
echo "📦 Starting Backend (FastAPI)..."
cd backend
source venv/bin/activate
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000 &
BACKEND_PID=$!

echo ""
echo "⏳ Waiting for backend to start..."
sleep 5

echo ""
echo "🎨 Starting Frontend (React)..."
cd ../frontend
npm run dev &
FRONTEND_PID=$!

echo ""
echo "✅ Development environment started!"
echo ""
echo "📱 Access your application:"
echo "   Frontend: http://localhost:3000"
echo "   Backend API: http://localhost:8000"
echo "   API Documentation: http://localhost:8000/docs"
echo ""
echo "⚠️  Note: You need to set up a database (PostgreSQL) and Redis for full functionality."
echo "   For now, the app will run with limited features."
echo ""
echo "Press Ctrl+C to stop all services"

# Wait for user to stop
wait
