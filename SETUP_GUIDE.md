# 📚 Complete Setup Guide - دليل الإعداد الشامل

## 🎯 Project Structure - بنية المشروع

```
University AI Chatbot App/
├── frontend/                 # التطبيق الأمامي
│   ├── src/
│   ├── package.json
│   └── vite.config.ts
├── backend/                  # خادم الـ API
│   ├── src/
│   │   ├── config/          # إعدادات قاعدة البيانات
│   │   ├── controllers/     # منطق الأعمال
│   │   ├── models/          # نماذج البيانات
│   │   ├── routes/          # مسارات API
│   │   ├── middleware/      # وسيط المصادقة والأخطاء
│   │   ├── utils/           # دوال مساعدة
│   │   └── index.ts         # ملف الخادم الرئيسي
│   ├── .env.example         # متغيرات البيئة
│   ├── package.json
│   └── tsconfig.json
```

## 🚀 Quick Start - البدء السريع

### الخطوة 1: تثبيت المكتبات

#### Frontend
```bash
cd "c:\Users\DELL\Downloads\University AI Chatbot App"
npm install
```

#### Backend
```bash
cd "c:\Users\DELL\Downloads\University AI Chatbot App\backend"
npm install
```

### الخطوة 2: إعداد متغيرات البيئة

#### Backend (.env)
انسخ `.env.example` إلى `.env` وحدّث:
```env
PORT=5000
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/ppu-chatbot
JWT_SECRET=your_super_secret_jwt_key_here
EMAIL_USER=your_email@gmail.com
EMAIL_PASSWORD=your_app_password
OPENAI_API_KEY=sk-your-openai-api-key
FRONTEND_URL=http://localhost:5173
```

#### Frontend (.env)
```env
VITE_API_URL=http://localhost:5000/api
```

### الخطوة 3: تشغيل المشروع

#### Terminal 1 - Backend
```bash
cd backend
npm run dev
```

#### Terminal 2 - Frontend
```bash
npm run dev
```

## 🔑 API Keys Setup - إعداد المفاتيح

### 1. OpenAI API Key
- اذهب إلى: https://platform.openai.com/api-keys
- أنشئ مفتاح جديد
- انسخه في `.env`

### 2. Gmail App Password
- فعّل Two-Factor Authentication على حساب Gmail
- اذهب إلى: https://myaccount.google.com/apppasswords
- اختر "Mail" و "Windows Computer"
- انسخ كلمة المرور في `.env`

### 3. MongoDB
- **Option A (محلي)**: شغّل MongoDB محلياً
  ```bash
  mongod
  ```
- **Option B (Cloud)**: استخدم MongoDB Atlas
  - اذهب إلى: https://www.mongodb.com/cloud/atlas
  - أنشئ cluster
  - انسخ connection string في `.env`

## 📡 API Documentation - توثيق API

### Base URL
```
http://localhost:5000/api
```

### Authentication Header
```
Authorization: Bearer YOUR_JWT_TOKEN
```

### Response Format
```json
{
  "success": true,
  "message": "Success message",
  "data": {}
}
```

### Endpoints

#### 🔐 Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/send-otp` | إرسال رمز التحقق |
| POST | `/auth/verify-otp` | التحقق من رمز OTP |
| GET | `/auth/profile` | الحصول على البيانات الشخصية |
| PUT | `/auth/profile` | تحديث البيانات الشخصية |

#### 💬 Chat
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/chat/send` | إرسال رسالة |
| GET | `/chat/history` | سجل المحادثات |
| POST | `/chat/rate` | تقييم الرد |

#### 📚 Subjects
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/subjects` | قائمة المواد |
| GET | `/subjects/:id` | تفاصيل المادة |
| POST | `/subjects` | إضافة مادة |

#### 📅 Schedule
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/schedule` | الجدول الدراسي |
| GET | `/schedule/today` | جدول اليوم |
| POST | `/schedule` | إضافة جدول |

#### 👨‍🏫 Doctors
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/doctors` | قائمة الأساتذة |
| GET | `/doctors/:id` | تفاصيل الأستاذ |
| POST | `/doctors` | إضافة أستاذ |

#### 📄 Files
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/files` | الملفات |
| GET | `/files/:id` | تفاصيل الملف |
| POST | `/files/upload` | رفع ملف |
| DELETE | `/files/:id` | حذف ملف |

#### 📊 Grades
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/grades` | الدرجات |
| GET | `/grades/:studentId` | درجات الطالب |
| POST | `/grades` | إضافة درجة |
| PUT | `/grades/:id` | تحديث الدرجة |

## 📝 Example Requests

### Send OTP
```bash
curl -X POST http://localhost:5000/api/auth/send-otp \
  -H "Content-Type: application/json" \
  -d '{"email": "student@ppu.edu"}'
```

### Verify OTP
```bash
curl -X POST http://localhost:5000/api/auth/verify-otp \
  -H "Content-Type: application/json" \
  -d '{"email": "student@ppu.edu", "otp": "123456"}'
```

### Send Chat Message
```bash
curl -X POST http://localhost:5000/api/chat/send \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "message": "ما هي مواعيد محاضراتي؟",
    "topic": "schedule"
  }'
```

### Get User Profile
```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## 🐛 Troubleshooting

### Backend Won't Start
```bash
# Check if port 5000 is in use
netstat -ano | findstr :5000

# Kill the process
taskkill /PID <PID> /F
```

### MongoDB Connection Error
```bash
# Check if MongoDB is running
mongod

# Or use MongoDB Atlas connection string
```

### Email Not Sending
- تأكد من تفعيل "Less Secure App Access" أو استخدام App Passwords
- اختبر البيانات باستخدام Gmail SMTP

### OpenAI Error
- تحقق من أن الـ API Key صحيح
- تأكد من توفر رصيد في الحساب

## 🔄 Database Seeding - إضافة بيانات تجريبية

```bash
# في backend/src يمكنك إنشاء ملف seed.ts
npm run seed
```

## 📦 Deployment - النشر

### Heroku
```bash
heroku login
heroku create your-app-name
git push heroku main
```

### Railway
- ربط GitHub repository
- اختر backend folder
- ضع متغيرات البيئة

### Render
- Create New Service
- اختر GitHub repo
- اختر Build Command: `npm install && npm run build`
- اختر Start Command: `npm start`

## 🎨 Frontend Integration

جميع استدعاءات API متوفرة في:
```typescript
import { auth, chat, subjects, schedule, doctors, files, grades } from '@/services/api';
```

## 📞 Support & Help

للدعم الفني:
- إنشاء Issue في GitHub
- التواصل مع الفريق التقني
- email: support@ppu.edu

---

**Last Updated**: May 25, 2026
**Version**: 1.0.0
**Status**: ✅ Production Ready
