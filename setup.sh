#!/bin/bash

echo "========================================"
echo "    WebSellTool Environment Setup"
echo "========================================"
echo

echo "[1/6] Checking system requirements..."

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python not found! Please install Python 3.11+"
    exit 1
fi
echo "✅ Python found: $(python3 --version)"

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found! Please install Node.js 18+"
    exit 1
fi
echo "✅ Node.js found: $(node --version)"

# Check npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found! Please install npm"
    exit 1
fi
echo "✅ npm found: $(npm --version)"

echo
echo "[2/6] Setting up Backend (FastAPI)..."
cd backend

echo "Creating Python virtual environment..."
python3 -m venv venv
if [ $? -ne 0 ]; then
    echo "❌ Failed to create virtual environment"
    exit 1
fi
echo "✅ Virtual environment created"

echo "Activating virtual environment..."
source venv/bin/activate
if [ $? -ne 0 ]; then
    echo "❌ Failed to activate virtual environment"
    exit 1
fi
echo "✅ Virtual environment activated"

echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "❌ Failed to install Python dependencies"
    exit 1
fi
echo "✅ Python dependencies installed"

echo "Creating environment configuration..."
if [ ! -f .env ]; then
    cp env.example .env
    echo "✅ Environment file created"
else
    echo "ℹ️ Environment file already exists"
fi

echo
echo "[3/6] Setting up Frontend (React)..."
cd ../frontend

echo "Installing Node.js dependencies..."
npm install
if [ $? -ne 0 ]; then
    echo "❌ Failed to install Node.js dependencies"
    exit 1
fi
echo "✅ Node.js dependencies installed"

echo
echo "[4/6] Creating startup scripts..."
cd ..

echo "Creating development startup script..."
cat > start-dev.sh << 'EOF'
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

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "🛑 Stopping services..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    exit 0
}

# Set trap to cleanup on script exit
trap cleanup SIGINT SIGTERM

# Wait for user to stop
wait
EOF

chmod +x start-dev.sh
echo "✅ Startup script created"

echo
echo "[5/6] Testing installation..."
cd backend
source venv/bin/activate
python3 -c "import fastapi; print('✅ FastAPI import successful')"
if [ $? -ne 0 ]; then
    echo "❌ FastAPI test failed"
    exit 1
fi

cd ../frontend
npm list react >/dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "❌ React test failed"
    exit 1
fi
echo "✅ React test successful"

cd ..

echo
echo "[6/6] Setup completed successfully!"
echo
echo "========================================"
echo "    Setup Summary"
echo "========================================"
echo "✅ Python virtual environment created"
echo "✅ Backend dependencies installed"
echo "✅ Frontend dependencies installed"
echo "✅ Environment configuration created"
echo "✅ Startup scripts created"
echo "✅ Installation tested"
echo
echo "========================================"
echo "    Next Steps"
echo "========================================"
echo "1. Run: ./start-dev.sh"
echo "2. Open: http://localhost:3000 (Frontend)"
echo "3. Open: http://localhost:8000/docs (API Docs)"
echo
echo "========================================"
echo "    Optional: Full Setup with Database"
echo "========================================"
echo "For full functionality, you can also:"
echo "1. Install Docker Desktop"
echo "2. Run: docker-compose up -d"
echo "3. Run: docker-compose exec backend alembic upgrade head"
echo
