# ⚡ Quick Start - PPU AI Chatbot

## 📌 Prerequisites

- Node.js v18+ or Docker
- 2GB RAM
- 1GB disk space

---

## Option 1: Run with Docker (Recommended)

### Start All Services

```bash
# Build and start
docker-compose up --build

# Services ready in ~30 seconds
# Frontend: http://localhost:5173
# Backend: http://localhost:5000
# Swagger: http://localhost:5000/api-docs
# MongoDB: localhost:27017
```

### Stop Services
```bash
docker-compose down
```

---

## Option 2: Run Manually (Development)

### Terminal 1 - Backend Server
```bash
cd backend
npm run dev
```
✅ Wait for: `PPU AI Chatbot Backend Server Started`

### Terminal 2 - Frontend Server
```bash
npm run dev
```
✅ Wait for: `Local: http://localhost:5173`

### Terminal 3 - Open Browser
```
http://localhost:5173
```

---

## 🧪 Test the Application

### Login with OTP
1. **Email**: `student1@ppu.edu.ps` (or any @ppu.edu.ps domain)
2. **Send OTP**: Click "إرسال رمز التحقق"
3. **Find OTP**:
   - Docker: `docker-compose logs -f backend` (search for "OTP Code:")
   - Manual: Check backend terminal console
4. **Enter Code**: Paste 6-digit code and click "التحقق من الرمز"
5. **Success**: Redirected to Chat page

### Verify API
```bash
curl http://localhost:5000/api/health
```

Expected response:
```json
{
  "status": "OK",
  "message": "PPU Chatbot API is running"
}
```

---

## 📚 Explore Features

After login, test each page:

- ✅ **Chat** (/chat) - AI chatbot
  - Ask: "What are the course requirements?"
  
- ✅ **Subjects** (/subjects) - View courses
  - Lists all available subjects
  
- ✅ **Schedule** (/schedule) - Class timetable
  - Daily and weekly schedule
  
- ✅ **Files** (/files) - Course documents
  - Browse and manage files
  
- ✅ **Doctors** (/doctors) - Faculty directory
  - Find instructor contact info
  
- ✅ **Grades** (/grades) - Academic performance
  - View GPA and semester grades

---

## 📊 API Documentation

### Interactive Swagger UI
```
http://localhost:5000/api-docs
```

### Test API Endpoints

#### Send OTP
```bash
curl -X POST http://localhost:5000/api/auth/send-otp \
  -H "Content-Type: application/json" \
  -d '{"email":"student1@ppu.edu.ps"}'

# Response: { "success": true, "message": "OTP sent" }
```

#### Verify OTP & Get Token
```bash
curl -X POST http://localhost:5000/api/auth/verify-otp \
  -H "Content-Type: application/json" \
  -d '{"email":"student1@ppu.edu.ps","otp":"123456"}'

# Response: { "token": "jwt-token...", "user": {...} }
```

#### Get User Profile (Protected)
```bash
# Replace TOKEN with JWT from verify response
curl http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer TOKEN"
```

#### Send Chat Message
```bash
curl -X POST http://localhost:5000/api/chat/send \
  -H "Authorization: Bearer TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"message":"What is the course requirement?"}'
```

---

## 🔐 Test Security Features

### Rate Limiting
```bash
# OTP endpoint allows 5 requests per 15 minutes
for i in {1..6}; do
  curl -X POST http://localhost:5000/api/auth/send-otp \
    -H "Content-Type: application/json" \
    -d '{"email":"test@ppu.edu.ps"}'
  echo "Request $i"
done

# 6th request returns: 429 Too Many Requests
```

### Email Validation
✅ Accepted:
- `student@ppu.edu`
- `user@ppu.edu.ps`

❌ Rejected:
- `student@gmail.com`
- `user@yahoo.com`

---

## 📋 Test Accounts

All test accounts work with any @ppu.edu.ps email:

```
Email: student1@ppu.edu.ps
Email: 221186@ppu.edu.ps
Email: amsh0592@gmail.com
```

OTP is displayed in console (development only)

---

## 🐛 Troubleshooting

### Port Already in Use

**Windows:**
```powershell
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

**macOS/Linux:**
```bash
lsof -i :5000
kill -9 <PID>
```

### MongoDB Connection Error

The application has automatic fallback to in-memory storage:
- ✅ Works without MongoDB for development
- ✅ Data resets on restart (not persistent)

To use MongoDB:
```bash
# With Docker: automatically handled
docker-compose up

# Manual: install MongoDB
# macOS: brew install mongodb-community
# Linux: apt-get install mongodb
# Windows: Download installer
```

### OTP Not Showing

1. Check backend terminal/logs for "🔐 OTP Code: XXXXXX"
2. For Docker: `docker-compose logs -f backend`
3. Ethereal Email shows preview URL in logs

### CORS Error

Verify .env configuration:
```bash
# Must match frontend URL exactly
FRONTEND_URL=http://localhost:5173 ✅
FRONTEND_URL=http://127.0.0.1:5173 ❌ (Different!)
```

### Slow Performance

- Check system resources: `docker stats`
- Increase Docker memory allocation
- Stop other applications using resources
- For large datasets, use MongoDB Atlas

---

## 📊 Monitor Application

### View Logs

**Docker:**
```bash
docker-compose logs -f backend      # Backend logs
docker-compose logs -f frontend     # Frontend logs
docker-compose logs -f mongodb      # Database logs
```

**Manual:**
```bash
tail -f logs/app-*.log              # All logs
tail -f logs/error-*.log            # Error logs
```

### Check Services

```bash
# Docker health status
docker-compose ps

# Manual health check
curl http://localhost:5000/api/health
curl http://localhost:5173           # Frontend
```

---

## 🎯 Checklist

- [ ] Frontend loads at http://localhost:5173
- [ ] Backend API responds to health check
- [ ] Can send OTP to test email
- [ ] OTP code visible in console/logs
- [ ] Can verify OTP and login
- [ ] Chat page displays with suggested questions
- [ ] Swagger docs load at http://localhost:5000/api-docs
- [ ] All 7 pages accessible (Chat, Subjects, Schedule, Files, Doctors, Grades)
- [ ] Rate limiting works (429 after 5 OTP requests)
- [ ] No errors in console/terminal

---

## 📚 Full Documentation

- **Complete Guide**: [IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md)
- **Deployment**: [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)
- **API Reference**: http://localhost:5000/api-docs
- **Project README**: [README.md](README.md)

---

## 🆘 Need Help?

**Common Issues:**
1. Port in use → Kill process on port
2. MongoDB error → App uses fallback in-memory storage
3. OTP missing → Check backend logs
4. CORS error → Verify FRONTEND_URL in .env
5. Slow server → Check docker stats

**Advanced Debugging:**
```bash
# Enable debug logging
DEBUG=ppu:* npm start

# Check all logs
logs/error-*.log

# Monitor in real-time
docker-compose logs --tail=50 -f
```

---

## 🚀 Deploy to Production

See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for:
- Docker production setup
- MongoDB Atlas connection
- SSL/TLS certificates
- Cloud platform deployment (Heroku, AWS, Digital Ocean)
- Security hardening

---

## ✨ What's Included

| Component | Status |
|-----------|--------|
| **Frontend** | 7 pages, 51 UI components ✅ |
| **Backend** | 30+ API endpoints ✅ |
| **Authentication** | OTP + JWT ✅ |
| **Database** | MongoDB + in-memory fallback ✅ |
| **Logging** | File-based with rotation ✅ |
| **Security** | Rate limiting, Helmet, CORS ✅ |
| **Documentation** | Swagger + guides ✅ |
| **Testing** | Jest unit tests ✅ |
| **Deployment** | Docker + Compose ✅ |

---

**Ready to get started? Run `docker-compose up --build` now! 🎉**
| Database | ⚠️ اختياري | محلي أو MongoDB Atlas |
| OpenAI | ⚠️ اختياري | للإجابات الذكية |

---

## 📋 الملفات المهمة

- `SETUP_GUIDE.md` - دليل الإعداد الشامل
- `API_REFERENCE.md` - توثيق جميع API endpoints
- `PROJECT_SUMMARY.md` - ملخص المشروع
- `.env` - متغيرات البيئة

---

## 🔧 للإعدادات المتقدمة

### قاعدة البيانات
```bash
# استخدم MongoDB محلياً
mongod

# أو استخدم MongoDB Atlas من cloud
# ثم أضف الـ connection string في backend/.env
```

### OpenAI API
1. اذهب إلى: https://platform.openai.com/api-keys
2. أنشئ API Key
3. أضفه في `backend/.env`

### خدمة البريد
1. فعّل Gmail App Passwords
2. أضف البيانات في `backend/.env`

---

## ✅ كل شيء جاهز!

```
✅ Frontend - جاهز  
✅ Backend - جاهز
✅ API - جاهز
✅ Documentation - جاهز
✅ TypeScript - جاهز
✅ Responsive Design - جاهز
```

### الآن يمكنك:
- 💬 تطوير الميزات الجديدة
- 🗄️ ربط قاعدة البيانات
- 🤖 إضافة OpenAI بشكل كامل
- 📧 إعداد خدمة البريد
- 🚀 نشر التطبيق للإنتاج

---

**النسخة**: 1.0.0
**الحالة**: 🟢 Production Ready
**التاريخ**: May 25, 2026

---

## 🆘 مساعدة سريعة

### الخادم لا يشتغل؟
```bash
# تحقق من أن port 5000 فارغ
netstat -ano | findstr :5000

# إذا كان مشغول، اقتل العملية
taskkill /PID <PID> /F
```

### Frontend لا يفتح؟
```bash
# تأكد من تثبيت المكتبات
npm install

# ثم شغل من جديد
npm run dev
```

### MongoDB connection error؟
- المتوقع في وضع التطوير بدون database
- عند الحاجة، ثبت MongoDB أو استخدم Atlas

---

**استمتع ببناء التطبيق! 🚀**
