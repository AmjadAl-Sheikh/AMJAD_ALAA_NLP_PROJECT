# Deployment Guide - PPU AI Chatbot

## 📋 Table of Contents

1. [Docker Deployment](#docker-deployment)
2. [Production Setup](#production-setup)
3. [Environment Configuration](#environment-configuration)
4. [Database Setup](#database-setup)
5. [Security Considerations](#security-considerations)
6. [Monitoring & Logging](#monitoring--logging)
7. [Troubleshooting](#troubleshooting)

---

## Docker Deployment

### Prerequisites

- Docker v20.10+
- Docker Compose v2.0+
- 2GB RAM minimum
- 1GB free disk space

### Quick Start with Docker

```bash
# 1. Clone the repository
git clone <repository-url>
cd "University AI Chatbot App"

# 2. Copy environment template
cp backend/.env.example backend/.env

# 3. Update .env with your configuration
nano backend/.env

# 4. Build and start containers
docker-compose up --build

# 5. Access the application
Frontend: http://localhost:5173
API: http://localhost:5000/api
Swagger: http://localhost:5000/api-docs
```

### Docker Compose Services

**mongodb** (Database)
- Image: mongo:7.0-alpine
- Port: 27017
- Volume: mongodb_data (persistent storage)
- Auth: admin / changeme (change in production)

**backend** (API Server)
- Build: Dockerfile.backend
- Port: 5000
- Depends on: mongodb
- Health Check: /api/health

**frontend** (Web Application)
- Build: Dockerfile.frontend
- Port: 5173
- Depends on: backend
- Health Check: http://localhost:5173

**nginx** (Reverse Proxy - Optional)
- Image: nginx:alpine
- Port: 80, 443
- Routes requests to frontend and backend

### Stop Services

```bash
# Stop running containers
docker-compose down

# Stop and remove volumes (clear database)
docker-compose down -v

# View logs
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mongodb
```

---

## Production Setup

### 1. Security Hardening

```bash
# Update environment variables for production
NODE_ENV=production
JWT_SECRET=<generate-strong-random-key>
OPENAI_API_KEY=<your-production-key>
EMAIL_USER=<production-email>
EMAIL_PASSWORD=<production-password>
```

### 2. Generate Strong JWT Secret

```bash
# Using Node.js
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"

# Using OpenSSL
openssl rand -hex 32
```

### 3. MongoDB Atlas Setup (Recommended for Production)

```bash
# Create cluster at https://www.mongodb.com/cloud/atlas

# Connection String
MONGODB_URI=mongodb+srv://<username>:<password>@cluster.mongodb.net/ppu-chatbot?retryWrites=true&w=majority
```

### 4. SSL/TLS Certificates

```bash
# Using Let's Encrypt with Certbot
certbot certonly --standalone -d your-domain.com

# Update nginx.conf with certificate paths
ssl_certificate /etc/letsencrypt/live/your-domain.com/fullchain.pem;
ssl_certificate_key /etc/letsencrypt/live/your-domain.com/privkey.pem;
```

### 5. Deploy to Cloud Platform

#### Heroku
```bash
# Install Heroku CLI
npm install -g heroku

# Login to Heroku
heroku login

# Create app
heroku create ppu-chatbot

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=<your-secret>
heroku config:set MONGODB_URI=<mongodb-atlas-uri>

# Deploy
git push heroku main
```

#### DigitalOcean App Platform
```bash
# Install doctl CLI
brew install doctl

# Create app.yaml
# Reference: Digital Ocean App Spec format

# Deploy
doctl apps create --spec app.yaml
```

#### AWS EC2
```bash
# Launch EC2 instance
# Install Docker and Docker Compose

# SSH into instance
ssh -i key.pem ec2-user@<instance-ip>

# Clone repository and deploy
git clone <repo>
cd "University AI Chatbot App"
docker-compose up -d
```

---

## Environment Configuration

### Development Environment

```bash
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/ppu-chatbot
JWT_SECRET=dev-secret-key
FRONTEND_URL=http://localhost:5173
```

### Production Environment

```bash
NODE_ENV=production
PORT=5000
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/ppu-chatbot
JWT_SECRET=<strong-random-key>
FRONTEND_URL=https://your-domain.com
OPENAI_API_KEY=<production-key>
EMAIL_USER=noreply@your-domain.com
EMAIL_PASSWORD=<smtp-password>
```

---

## Database Setup

### MongoDB Local Setup

```bash
# Install MongoDB
# macOS
brew tap mongodb/brew
brew install mongodb-community

# Linux
sudo apt-get install -y mongodb

# Windows
# Download from https://www.mongodb.com/try/download/community

# Start MongoDB
mongod --dbpath /path/to/data

# Access MongoDB Shell
mongosh
```

### Database Initialization

```javascript
// Create database and collections
use('ppu-chatbot');

// Create indexes for better performance
db.users.createIndex({ email: 1 }, { unique: true });
db.subjects.createIndex({ code: 1 }, { unique: true });
db.chatmessages.createIndex({ userId: 1, createdAt: -1 });
db.grades.createIndex({ student: 1, subject: 1, semester: 1 });
```

### Backup and Restore

```bash
# Backup MongoDB
mongodump --db ppu-chatbot --out /path/to/backup

# Restore MongoDB
mongorestore --db ppu-chatbot /path/to/backup/ppu-chatbot

# With Docker
docker exec ppu-mongodb mongodump --db ppu-chatbot --out /backup
docker cp ppu-mongodb:/backup ./local-backup
```

---

## Security Considerations

### 1. Helmet Security Headers

```typescript
// Already configured in index.ts
app.use(helmet());
// Protects against: XSS, Clickjacking, MIME Sniffing, etc.
```

### 2. CORS Configuration

```typescript
// Whitelist only trusted origins
cors({
  origin: process.env.FRONTEND_URL,
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization']
})
```

### 3. Rate Limiting

```
OTP Requests: 5 per 15 minutes per IP
OTP Verification: 3 per 15 minutes per email
Chat Messages: 30 per minute per user
File Uploads: 10 per hour per user
General API: 100 per 15 minutes per IP
```

### 4. JWT Best Practices

- ✅ Use strong secret key (32+ characters)
- ✅ Set short expiration times (7 days max)
- ✅ Always send JWT in Authorization header
- ✅ Validate JWT on every protected route
- ❌ Never store JWT in localStorage for sensitive data

### 5. Password & Data Protection

```typescript
// Hash sensitive data
const passwordHash = await bcrypt.hash(password, 10);

// Validate email domain
const validDomains = ['@ppu.edu', '@ppu.edu.ps'];
const isValid = validDomains.some(domain => email.endsWith(domain));
```

### 6. Environment Variables

```bash
# NEVER commit .env to version control
# Use .env.example as template
# In production, use secure secrets manager:
# - AWS Secrets Manager
# - HashiCorp Vault
# - Azure Key Vault
```

---

## Monitoring & Logging

### Logging Configuration

Logs are stored in `/logs` directory with daily rotation:
- `app-YYYY-MM-DD.log` - All logs
- `error-YYYY-MM-DD.log` - Error logs only

```bash
# View logs in Docker
docker-compose logs -f backend

# View logs on host
tail -f logs/app-*.log
tail -f logs/error-*.log
```

### Log Levels

- **DEBUG**: Detailed diagnostic information
- **INFO**: General information messages
- **WARN**: Warning messages for potential issues
- **ERROR**: Error messages with full stack traces

### Monitoring Best Practices

1. **Application Health**
   - Monitor `/api/health` endpoint
   - Check response time and status code

2. **Database Health**
   - Monitor MongoDB connection status
   - Track query performance
   - Set up backup automation

3. **API Metrics**
   - Response times per endpoint
   - Error rates and status codes
   - Request volume per endpoint
   - Authentication success/failure rates

4. **System Resources**
   - CPU usage
   - Memory usage
   - Disk space
   - Network bandwidth

### Integration with External Monitoring

```bash
# Sentry (Error tracking)
SENTRY_DSN=https://key@sentry.io/12345

# DataDog
DD_TRACE_ENABLED=true
DD_ENV=production

# New Relic
NEW_RELIC_LICENSE_KEY=<key>
```

---

## Troubleshooting

### Common Issues

#### 1. MongoDB Connection Timeout

```
Error: Operation 'users.findOne()' buffering timed out
```

**Solution:**
```bash
# Check MongoDB is running
docker-compose logs mongodb

# Verify connection string
MONGODB_URI=mongodb://admin:changeme@mongodb:27017/ppu-chatbot?authSource=admin

# Restart services
docker-compose restart mongodb backend
```

#### 2. Port Already in Use

```
Error: listen EADDRINUSE: address already in use :::5000
```

**Solution:**
```bash
# Find process using port
lsof -i :5000 # macOS/Linux
netstat -ano | findstr :5000 # Windows

# Kill process or use different port
docker-compose down
# Change PORT=5001 in .env
```

#### 3. CORS Errors

```
Access to XMLHttpRequest blocked by CORS policy
```

**Solution:**
```typescript
// Update CORS configuration
cors({
  origin: process.env.FRONTEND_URL,
  credentials: true
})

// Ensure FRONTEND_URL matches exactly
FRONTEND_URL=http://localhost:5173 // ✅
FRONTEND_URL=http://127.0.0.1:5173 // ❌
```

#### 4. OTP Email Not Sending

```
Error: Email service error
```

**Solution:**
```bash
# For development: Use Ethereal Email (auto-configured)
# For production: Set up Gmail or SMTP
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=<app-password> # Not your regular password!
```

### Debug Mode

```bash
# Enable debug logging
DEBUG=ppu:* npm start

# View all environment variables
docker-compose exec backend env | sort
```

### Health Checks

```bash
# Check API health
curl http://localhost:5000/api/health

# Check database connection
curl http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer <token>"

# Check Swagger documentation
curl http://localhost:5000/api-docs.json
```

---

## Support & Documentation

- **API Documentation**: http://localhost:5000/api-docs
- **GitHub**: <repository-url>
- **Issues**: <repository-issues-url>
- **Email**: it@ppu.edu.ps

---

## License

MIT License - See LICENSE file for details

## Changelog

### Version 1.0.0 (Current)
- ✅ OTP Authentication
- ✅ AI Chat Integration
- ✅ Academic Features (Grades, Schedule, Subjects)
- ✅ Docker Deployment
- ✅ Swagger Documentation
- ✅ Rate Limiting & Security
- ✅ Comprehensive Logging
