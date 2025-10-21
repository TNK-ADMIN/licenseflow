# 🚀 WebSellTool - Quick Start Guide

## 📋 Lệnh Setup Môi Trường

### 1. Kiểm tra môi trường hiện tại
```bash
# Windows
check-env.bat

# Linux/Mac
chmod +x check-env.sh
./check-env.sh
```

### 2. Setup cơ bản (Không cần Docker)
```bash
# Windows
setup.bat

# Linux/Mac
chmod +x setup.sh
./setup.sh
```

### 3. Setup đầy đủ với Docker (Khuyến nghị)
```bash
# Windows
setup-docker.bat

# Linux/Mac
chmod +x setup-docker.sh
./setup-docker.sh
```

### 4. Khởi chạy ứng dụng
```bash
# Windows
start-dev.bat

# Linux/Mac
./start-dev.sh
```

## 🎯 Các bước thực hiện

### Bước 1: Clone dự án
```bash
git clone <repository-url>
cd webselltool
```

### Bước 2: Chạy setup
```bash
# Chọn một trong hai cách:

# Cách 1: Setup cơ bản (nhanh)
setup.bat

# Cách 2: Setup với Docker (đầy đủ tính năng)
setup-docker.bat
```

### Bước 3: Khởi chạy
```bash
start-dev.bat
```

### Bước 4: Truy cập ứng dụng
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

## 🔧 Các lệnh hữu ích

### Quản lý Backend
```bash
# Kích hoạt virtual environment
cd backend
.\venv\Scripts\activate  # Windows
source venv/bin/activate # Linux/Mac

# Chạy backend
uvicorn app.main:app --reload

# Chạy tests
pytest

# Format code
black .
isort .
```

### Quản lý Frontend
```bash
# Cài đặt dependencies
cd frontend
npm install

# Chạy development server
npm run dev

# Build production
npm run build

# Chạy tests
npm test
```

### Quản lý Docker
```bash
# Khởi động services
docker-compose up -d

# Xem logs
docker-compose logs -f

# Dừng services
docker-compose down

# Restart services
docker-compose restart

# Xem trạng thái
docker-compose ps
```

## 🐛 Troubleshooting

### Lỗi thường gặp

**1. Port đã được sử dụng**
```bash
# Tìm process
netstat -ano | findstr :8000  # Windows
lsof -i :8000                 # Linux/Mac

# Kill process
taskkill /PID <PID> /F        # Windows
kill -9 <PID>                 # Linux/Mac
```

**2. Lỗi Python dependencies**
```bash
cd backend
.\venv\Scripts\activate
pip install -r requirements.txt --force-reinstall
```

**3. Lỗi Node.js dependencies**
```bash
cd frontend
rm -rf node_modules package-lock.json
npm install
```

**4. Lỗi Docker**
```bash
# Restart Docker Desktop
# Hoặc
docker-compose down
docker-compose up -d
```

## 📚 Tài liệu tham khảo

- [README.md](README.md) - Tổng quan dự án
- [SETUP.md](SETUP.md) - Hướng dẫn setup chi tiết
- [API Documentation](http://localhost:8000/docs) - API docs (sau khi khởi chạy)

## 🆘 Hỗ trợ

Nếu gặp vấn đề:
1. Chạy `check-env.bat` để kiểm tra môi trường
2. Xem troubleshooting section ở trên
3. Tạo issue trên GitHub
4. Liên hệ support: support@webselltool.com
