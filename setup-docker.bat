@echo off
echo ========================================
echo    WebSellTool Docker Setup
echo ========================================
echo.

echo [1/4] Checking Docker installation...
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker not found! Please install Docker Desktop first.
    echo Download from: https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
)
echo ✅ Docker found

docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker Compose not found! Please install Docker Compose.
    pause
    exit /b 1
)
echo ✅ Docker Compose found

echo.
echo [2/4] Creating environment configuration...
if not exist backend\.env (
    copy backend\env.example backend\.env
    echo ✅ Environment file created
) else (
    echo ℹ️ Environment file already exists
)

echo.
echo [3/4] Starting Docker services...
docker-compose up -d
if errorlevel 1 (
    echo ❌ Failed to start Docker services
    pause
    exit /b 1
)
echo ✅ Docker services started

echo.
echo [4/4] Setting up database...
echo Waiting for database to be ready...
timeout /t 10 /nobreak > nul

echo Running database migrations...
docker-compose exec backend alembic upgrade head
if errorlevel 1 (
    echo ❌ Failed to run database migrations
    pause
    exit /b 1
)
echo ✅ Database migrations completed

echo Creating admin user...
docker-compose exec backend python -c "
from app.database import SessionLocal
from app.models import User
from app.core.security import get_password_hash

db = SessionLocal()
try:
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

echo.
echo ========================================
echo    Docker Setup Completed!
echo ========================================
echo ✅ All services are running
echo ✅ Database is configured
echo ✅ Admin user created
echo.
echo ========================================
echo    Access Your Application
echo ========================================
echo 📱 Frontend: http://localhost:3000
echo 🔧 Backend API: http://localhost:8000
echo 📚 API Documentation: http://localhost:8000/docs
echo 👤 Admin Panel: http://localhost:3000/admin
echo.
echo ========================================
echo    Admin Credentials
echo ========================================
echo Email: admin@webselltool.com
echo Password: admin123
echo.
echo ========================================
echo    Management Commands
echo ========================================
echo View logs: docker-compose logs -f
echo Stop services: docker-compose down
echo Restart services: docker-compose restart
echo View status: docker-compose ps
echo.
echo Press any key to exit...
pause >nul
