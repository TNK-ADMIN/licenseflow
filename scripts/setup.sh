#!/bin/bash

# WebSellTool Setup Script
echo "🚀 Setting up WebSellTool..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Create .env file if it doesn't exist
if [ ! -f backend/.env ]; then
    echo "📝 Creating .env file..."
    cp backend/env.example backend/.env
    echo "✅ Created .env file. Please update it with your configuration."
fi

# Start services
echo "🐳 Starting Docker services..."
docker-compose up -d

# Wait for database to be ready
echo "⏳ Waiting for database to be ready..."
sleep 10

# Run database migrations
echo "🗄️ Running database migrations..."
docker-compose exec backend alembic upgrade head

# Create initial admin user
echo "👤 Creating initial admin user..."
docker-compose exec backend python -c "
from app.database import SessionLocal
from app.models import User
from app.core.security import get_password_hash

db = SessionLocal()
try:
    # Check if admin user already exists
    admin_user = db.query(User).filter(User.email == 'admin@webselltool.com').first()
    if not admin_user:
        admin_user = User(
            email='admin@webselltool.com',
            name='Admin User',
            password_hash=get_password_hash('admin123'),
            role='admin'
        )
        db.add(admin_user)
        db.commit()
        print('✅ Admin user created: admin@webselltool.com / admin123')
    else:
        print('ℹ️ Admin user already exists')
finally:
    db.close()
"

echo ""
echo "🎉 Setup complete!"
echo ""
echo "📱 Access your application:"
echo "   Frontend: http://localhost:3000"
echo "   Backend API: http://localhost:8000"
echo "   API Docs: http://localhost:8000/docs"
echo ""
echo "👤 Admin credentials:"
echo "   Email: admin@webselltool.com"
echo "   Password: admin123"
echo ""
echo "🔧 To stop the services: docker-compose down"
echo "📊 To view logs: docker-compose logs -f"
