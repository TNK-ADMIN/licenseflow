# Contributing to LicenseFlow

Thank you for your interest in contributing to LicenseFlow! This document provides guidelines and information for contributors.

## 🚀 Getting Started

### Prerequisites
- Python 3.11+
- Node.js 18+
- Git
- Docker (optional but recommended)

### Development Setup
1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/your-username/licenseflow.git
   cd licenseflow
   ```
3. Run the setup script:
   ```bash
   # Windows
   setup.bat
   
   # Linux/Mac
   chmod +x setup.sh
   ./setup.sh
   ```

## 📝 How to Contribute

### Reporting Bugs
- Use the bug report template
- Include steps to reproduce
- Provide environment details
- Add screenshots if applicable

### Suggesting Features
- Use the feature request template
- Describe the problem and proposed solution
- Consider alternatives
- Provide use cases

### Code Contributions
1. Create a feature branch from `develop`
2. Make your changes
3. Add tests for new functionality
4. Ensure all tests pass
5. Update documentation if needed
6. Submit a pull request

## 🧪 Testing

### Backend Tests
```bash
cd backend
source venv/bin/activate  # Linux/Mac
# or
.\venv\Scripts\activate   # Windows

pytest
```

### Frontend Tests
```bash
cd frontend
npm test
```

### Integration Tests
```bash
docker-compose up -d
docker-compose exec backend pytest
```

## 📋 Code Style

### Python
- Follow PEP 8
- Use Black for formatting
- Use isort for import sorting
- Type hints for functions

```bash
cd backend
black .
isort .
flake8 .
```

### JavaScript/React
- Use Prettier for formatting
- Follow ESLint rules
- Use functional components with hooks
- TypeScript preferred for new components

```bash
cd frontend
npm run lint
npm run format
```

## 📚 Documentation

- Update README.md for major changes
- Add JSDoc comments for functions
- Update API documentation
- Include examples in docstrings

## 🔄 Pull Request Process

1. **Fork and Branch**: Create a feature branch from `develop`
2. **Code**: Implement your changes with tests
3. **Test**: Ensure all tests pass
4. **Document**: Update relevant documentation
5. **Submit**: Create a pull request with a clear description

### PR Template
- Use the provided PR template
- Include screenshots for UI changes
- Reference related issues
- Ensure CI passes

## 🏷️ Commit Messages

Use conventional commits:
```
feat: add license activation endpoint
fix: resolve payment webhook issue
docs: update API documentation
test: add unit tests for license service
refactor: improve error handling
```

## 🐛 Issue Labels

- `bug`: Something isn't working
- `enhancement`: New feature or request
- `documentation`: Improvements to documentation
- `good first issue`: Good for newcomers
- `help wanted`: Extra attention is needed
- `priority: high`: High priority issue
- `priority: low`: Low priority issue

## 📞 Getting Help

- Check existing issues and discussions
- Join our Discord community
- Email: support@licenseflow.com
- Create a discussion for questions

## 🎯 Development Roadmap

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

## 🏆 Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes
- Project documentation

Thank you for contributing to LicenseFlow! 🎉
