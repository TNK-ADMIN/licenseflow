# Hướng dẫn Setup WebSellTool

## 🚀 Setup Nhanh (Không cần Docker)

### Yêu cầu hệ thống
- Python 3.11+
- Node.js 18+
- Git

### Bước 1: Clone và cài đặt Backend
```bash
# Clone repository
git clone <repository-url>
cd webselltool

# Setup backend
cd backend
python -m venv venv

# Windows
.\venv\Scripts\activate

# Linux/Mac
source venv/bin/activate

# Cài đặt dependencies
pip install -r requirements.txt

# Copy file cấu hình
copy env.example .env  # Windows
cp env.example .env    # Linux/Mac
```

### Bước 2: Cài đặt Frontend
```bash
cd ../frontend
npm install
```

### Bước 3: Khởi chạy ứng dụng

**Windows:**
```bash
# Chạy script tự động
start-dev.bat

# Hoặc chạy thủ công
# Terminal 1 - Backend
cd backend
.\venv\Scripts\activate
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2 - Frontend
cd frontend
npm run dev
```

**Linux/Mac:**
```bash
# Chạy script tự động
chmod +x start-dev.sh
./start-dev.sh

# Hoặc chạy thủ công
# Terminal 1 - Backend
cd backend
source venv/bin/activate
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Terminal 2 - Frontend
cd frontend
npm run dev
```

### Bước 4: Truy cập ứng dụng
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

---

## 🐳 Setup Đầy đủ với Docker (Khuyến nghị)

### Yêu cầu
- Docker Desktop
- Docker Compose

### Bước 1: Cài đặt Docker Desktop
1. Tải Docker Desktop từ: https://www.docker.com/products/docker-desktop/
2. Cài đặt và khởi động Docker Desktop
3. Đảm bảo Docker đang chạy

### Bước 2: Setup với Docker
```bash
# Clone repository
git clone <repository-url>
cd webselltool

# Tạo file .env
copy backend\env.example backend\.env  # Windows
cp backend/env.example backend/.env    # Linux/Mac

# Khởi chạy tất cả services
docker-compose up -d

# Chạy database migrations
docker-compose exec backend alembic upgrade head

# Tạo admin user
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
```

### Bước 3: Truy cập ứng dụng
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **Admin Panel**: http://localhost:3000/admin

### Quản lý Docker services
```bash
# Xem logs
docker-compose logs -f

# Dừng services
docker-compose down

# Khởi động lại
docker-compose restart

# Xem trạng thái
docker-compose ps
```

---

## ⚙️ Cấu hình

### File .env
Chỉnh sửa file `backend/.env` với thông tin của bạn:

```env
# Database
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/webselltool

# Redis
REDIS_URL=redis://localhost:6379

# JWT
JWT_SECRET_KEY=your-super-secret-jwt-key-change-in-production
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# Stripe (Để test thanh toán)
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret

# Email (Tùy chọn)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password

# App
APP_NAME=WebSellTool
DEBUG=true
FRONTEND_URL=http://localhost:3000
```

### Cấu hình Stripe (Tùy chọn)
1. Tạo tài khoản Stripe: https://stripe.com
2. Lấy API keys từ dashboard
3. Cập nhật trong file .env
4. Cấu hình webhook endpoint: `http://localhost:8000/webhooks/stripe`

---

## 🧪 Testing

### Test Backend
```bash
cd backend
source venv/bin/activate  # Linux/Mac
# hoặc
.\venv\Scripts\activate   # Windows

pytest
```

### Test Frontend
```bash
cd frontend
npm test
```

---

## 🐛 Troubleshooting

### Lỗi thường gặp

**1. Port đã được sử dụng**
```bash
# Tìm process đang sử dụng port
netstat -ano | findstr :8000  # Windows
lsof -i :8000                 # Linux/Mac

# Kill process
taskkill /PID <PID> /F        # Windows
kill -9 <PID>                 # Linux/Mac
```

**2. Lỗi database connection**
- Đảm bảo PostgreSQL đang chạy
- Kiểm tra DATABASE_URL trong .env
- Chạy migrations: `alembic upgrade head`

**3. Lỗi Redis connection**
- Đảm bảo Redis đang chạy
- Kiểm tra REDIS_URL trong .env

**4. Lỗi npm install**
```bash
# Xóa node_modules và cài lại
rm -rf node_modules package-lock.json
npm install
```

**5. Lỗi Python dependencies**
```bash
# Cập nhật pip
python -m pip install --upgrade pip

# Cài lại dependencies
pip install -r requirements.txt --force-reinstall
```

---

## 📚 Tài liệu tham khảo

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [React Documentation](https://reactjs.org/docs/)
- [TailwindCSS Documentation](https://tailwindcss.com/docs)
- [Stripe Documentation](https://stripe.com/docs)
- [Docker Documentation](https://docs.docker.com/)

---

## 🆘 Hỗ trợ

Nếu gặp vấn đề, hãy:
1. Kiểm tra logs: `docker-compose logs -f`
2. Xem troubleshooting section ở trên
3. Tạo issue trên GitHub
4. Liên hệ support: support@webselltool.com
