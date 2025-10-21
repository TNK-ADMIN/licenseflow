# LicenseFlow - Professional Software Licensing Platform

A comprehensive platform for selling software with automated license generation, secure activation, and payment processing.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![React 18](https://img.shields.io/badge/react-18-blue.svg)](https://reactjs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.104+-green.svg)](https://fastapi.tiangolo.com/)
[![Docker](https://img.shields.io/badge/docker-ready-blue.svg)](https://www.docker.com/)

## 🚀 Features

### Core Features
- **Secure License Generation**: Advanced encryption and device binding
- **Instant Activation**: Automated license generation after payment
- **Global Payments**: Stripe integration with multiple currencies
- **Analytics Dashboard**: Track sales, activations, and user behavior
- **User Management**: Manage customers, licenses, and support requests
- **Easy Integration**: Simple API with comprehensive documentation

### Technical Features
- **FastAPI Backend**: High-performance Python API
- **React Frontend**: Modern, responsive UI with TailwindCSS
- **PostgreSQL Database**: Reliable data storage with migrations
- **Redis Caching**: Fast response times and rate limiting
- **JWT Authentication**: Secure user sessions
- **Docker Support**: Easy deployment and scaling

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   React Frontend │    │  FastAPI Backend │    │   PostgreSQL    │
│                 │    │                 │    │                 │
│ • Landing Page  │◄──►│ • License API   │◄──►│ • Users         │
│ • Admin Panel   │    │ • Payment API   │    │ • Orders        │
│ • User Dashboard│    │ • Auth API      │    │ • Licenses      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │
                                ▼
                       ┌─────────────────┐
                       │      Redis      │
                       │                 │
                       │ • Caching       │
                       │ • Rate Limiting │
                       └─────────────────┘
```

## 🛠️ Tech Stack

### Backend
- **FastAPI** - Modern Python web framework
- **SQLAlchemy** - ORM for database operations
- **Alembic** - Database migrations
- **PostgreSQL** - Primary database
- **Redis** - Caching and rate limiting
- **Stripe** - Payment processing
- **JWT** - Authentication tokens

### Frontend
- **React 18** - UI framework
- **Vite** - Build tool
- **TailwindCSS** - Styling
- **Framer Motion** - Animations
- **React Router** - Navigation
- **Axios** - HTTP client

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Local development
- **GitHub Actions** - CI/CD (planned)

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- Node.js 18+ (for local development)
- Python 3.11+ (for local development)

### Using Docker (Recommended)

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd webselltool
   ```

2. **Start the services**
   ```bash
   docker-compose up -d
   ```

3. **Run database migrations**
   ```bash
   docker-compose exec backend alembic upgrade head
   ```

4. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8000
   - API Documentation: http://localhost:8000/docs

### Local Development

1. **Backend Setup**
   ```bash
   cd backend
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   pip install -r requirements.txt
   uvicorn app.main:app --reload
   ```

2. **Frontend Setup**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```

3. **Database Setup**
   ```bash
   # Start PostgreSQL and Redis
   docker-compose up -d db redis
   
   # Run migrations
   cd backend
   alembic upgrade head
   ```

## 📊 API Endpoints

### Authentication
- `POST /api/v1/auth/register` - User registration
- `POST /api/v1/auth/token` - User login
- `GET /api/v1/auth/me` - Get current user

### Licenses
- `POST /api/v1/licenses/activate` - Activate license
- `POST /api/v1/licenses/validate` - Validate license
- `GET /api/v1/licenses/my-licenses` - Get user licenses

### Payments
- `GET /api/v1/payments/products` - Get available products
- `POST /api/v1/payments/create-checkout-session` - Create Stripe session
- `GET /api/v1/payments/orders` - Get user orders

### Admin
- `GET /api/v1/admin/stats` - Dashboard statistics
- `GET /api/v1/admin/users` - List users
- `GET /api/v1/admin/orders` - List orders
- `GET /api/v1/admin/licenses` - List licenses
- `POST /api/v1/admin/licenses` - Create license
- `PATCH /api/v1/admin/licenses/{id}` - Update license
- `POST /api/v1/admin/licenses/{id}/revoke` - Revoke license

### Webhooks
- `POST /webhooks/stripe` - Stripe payment webhook

## 🔐 License System

### License Key Format
```
PRO-XXXXXXXXXX-XXXX
│   │           │
│   │           └─ Checksum (4 chars)
│   └─ Random payload (10 chars)
└─ Product prefix
```

### Activation Flow
1. User purchases software
2. Payment webhook creates license
3. User receives license key via email
4. Software calls activation API
5. System validates and binds device
6. Returns JWT token for future validation

### Device Binding
- **Soft Binding**: Allow N activations with device management
- **Strict Binding**: Bind to first device only
- **Floating License**: Check out/in from license server

## 💳 Payment Integration

### Stripe Setup
1. Create Stripe account
2. Get API keys from dashboard
3. Set webhook endpoint: `https://yourdomain.com/webhooks/stripe`
4. Configure webhook events:
   - `checkout.session.completed`
   - `payment_intent.payment_failed`
   - `charge.dispute.created`

### Supported Payment Methods
- Credit/Debit Cards
- Digital Wallets (Apple Pay, Google Pay)
- Bank Transfers (SEPA, ACH)
- Buy Now, Pay Later (Klarna, Afterpay)

## 🔒 Security Features

### Authentication
- JWT tokens with expiration
- Password hashing with bcrypt
- Rate limiting on auth endpoints
- CSRF protection

### License Security
- HMAC-signed license keys
- Device fingerprinting
- Activation limits
- Revocation capabilities

### API Security
- Request rate limiting
- Input validation
- SQL injection prevention
- XSS protection

## 📈 Monitoring & Analytics

### Metrics Tracked
- License activations
- Failed activation attempts
- Revenue and conversion rates
- User behavior patterns
- Geographic distribution

### Alerts
- Unusual activation patterns
- High failure rates
- Payment disputes
- System errors

## 🚀 Deployment

### Production Checklist
- [ ] Set strong JWT secret
- [ ] Configure production database
- [ ] Set up SSL certificates
- [ ] Configure email service
- [ ] Set up monitoring
- [ ] Configure backups
- [ ] Set up CDN
- [ ] Configure rate limiting

### Environment Variables
```bash
# Database
DATABASE_URL=postgresql://user:pass@host:port/db

# Redis
REDIS_URL=redis://host:port

# JWT
JWT_SECRET_KEY=your-super-secret-key
JWT_ALGORITHM=HS256

# Stripe
STRIPE_SECRET_KEY=sk_live_...
STRIPE_PUBLISHABLE_KEY=pk_live_...
STRIPE_WEBHOOK_SECRET=whsec_...

# Email
SMTP_HOST=smtp.gmail.com
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password
```

## 🧪 Testing

### Backend Tests
```bash
cd backend
pytest
```

### Frontend Tests
```bash
cd frontend
npm test
```

### Integration Tests
```bash
# Test payment flow
python tests/test_payment_flow.py

# Test license activation
python tests/test_license_activation.py
```

## 📚 Documentation

- [API Documentation](http://localhost:8000/docs) - Interactive API docs
- [License Integration Guide](docs/license-integration.md)
- [Payment Setup Guide](docs/payment-setup.md)
- [Deployment Guide](docs/deployment.md)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

- **Documentation**: [docs.webselltool.com](https://docs.webselltool.com)
- **Email**: support@webselltool.com
- **Discord**: [Join our community](https://discord.gg/webselltool)

## 🗺️ Roadmap

### Phase 1 (Current)
- [x] Core licensing system
- [x] Payment integration
- [x] Basic admin panel
- [x] User dashboard

### Phase 2 (Next)
- [ ] Advanced analytics
- [ ] Multi-tenant support
- [ ] API rate limiting
- [ ] Email templates

### Phase 3 (Future)
- [ ] Mobile app
- [ ] White-label solution
- [ ] Advanced reporting
- [ ] Third-party integrations

---

**Built with ❤️ for the developer community**
