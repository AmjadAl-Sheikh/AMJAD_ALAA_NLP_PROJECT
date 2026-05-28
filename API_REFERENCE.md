# 🚀 API Reference - مرجع API الكامل

## 📋 Table of Contents
- [Authentication](#authentication)
- [Chat](#chat)
- [Subjects](#subjects)
- [Schedule](#schedule)
- [Doctors](#doctors)
- [Files](#files)
- [Grades](#grades)

---

## 🔐 Authentication

### Send OTP Email
**POST** `/auth/send-otp`

إرسال رمز تحقق إلى البريد الإلكتروني

**Request:**
```json
{
  "email": "student@ppu.edu"
}
```

**Response:**
```json
{
  "success": true,
  "message": "OTP sent to your email",
  "email": "student@ppu.edu"
}
```

---

### Verify OTP
**POST** `/auth/verify-otp`

التحقق من رمز OTP وإرجاع JWT Token

**Request:**
```json
{
  "email": "student@ppu.edu",
  "otp": "123456"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_id",
    "email": "student@ppu.edu",
    "firstName": "أحمد",
    "lastName": "محمود",
    "department": "علوم الحاسوب",
    "semester": 4
  }
}
```

---

### Get Profile
**GET** `/auth/profile`

الحصول على بيانات الملف الشخصي

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
```

**Response:**
```json
{
  "success": true,
  "user": {
    "_id": "user_id",
    "email": "student@ppu.edu",
    "firstName": "أحمد",
    "lastName": "محمود",
    "department": "علوم الحاسوب",
    "semester": 4,
    "phone": "0597123456",
    "isVerified": true,
    "lastLogin": "2026-05-25T16:00:00Z"
  }
}
```

---

### Update Profile
**PUT** `/auth/profile`

تحديث بيانات الملف الشخصي

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json
```

**Request:**
```json
{
  "firstName": "أحمد",
  "lastName": "محمود",
  "phone": "0597123456",
  "department": "علوم الحاسوب",
  "semester": 4
}
```

**Response:**
```json
{
  "success": true,
  "message": "Profile updated",
  "user": { ... }
}
```

---

## 💬 Chat

### Send Message
**POST** `/chat/send`

إرسال رسالة للمساعد الذكي

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json
```

**Request:**
```json
{
  "message": "ما هي مواعيد محاضراتي اليوم؟",
  "topic": "schedule"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Message sent",
  "data": {
    "id": "chat_id",
    "message": "ما هي مواعيد محاضراتي اليوم؟",
    "response": "محاضراتك اليوم في الساعات التالية...",
    "timestamp": "2026-05-25T16:00:00Z"
  }
}
```

---

### Get Chat History
**GET** `/chat/history?limit=50&skip=0`

الحصول على سجل المحادثات السابقة

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
```

**Query Parameters:**
- `limit` (optional): عدد الرسائل (افتراضي: 50)
- `skip` (optional): تخطي العدد (افتراضي: 0)

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "chat_id",
      "message": "السؤال الأول",
      "response": "الرد الأول",
      "createdAt": "2026-05-25T15:00:00Z"
    }
  ],
  "pagination": {
    "total": 100,
    "limit": 50,
    "skip": 0
  }
}
```

---

### Rate Message
**POST** `/chat/rate`

تقييم رد الـ Chatbot

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json
```

**Request:**
```json
{
  "messageId": "chat_id",
  "rating": 5
}
```

**Response:**
```json
{
  "success": true,
  "message": "Rating submitted",
  "data": { ... }
}
```

---

## 📚 Subjects

### Get Subjects
**GET** `/subjects?department=علوم الحاسوب&semester=4`

الحصول على قائمة المواد

**Headers:**
```
Authorization: Bearer YOUR_JWT_TOKEN
```

**Query Parameters:**
- `department` (optional): القسم
- `semester` (optional): الفصل الدراسي

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "subject_id",
      "code": "CS301",
      "name": "Data Structures",
      "nameAr": "هياكل البيانات",
      "credits": 3,
      "instructor": {
        "_id": "doctor_id",
        "firstName": "محمد",
        "lastName": "علي",
        "email": "m.ali@ppu.edu"
      }
    }
  ]
}
```

---

### Get Subject Details
**GET** `/subjects/:subjectId`

الحصول على تفاصيل مادة محددة

**Response:**
```json
{
  "success": true,
  "data": {
    "_id": "subject_id",
    "code": "CS301",
    "name": "Data Structures",
    "nameAr": "هياكل البيانات",
    "description": "وصف المادة...",
    "credits": 3,
    "students": [ ... ],
    "instructor": { ... }
  }
}
```

---

## 📅 Schedule

### Get Schedule
**GET** `/schedule?semester=4&dayOfWeek=2`

الحصول على الجدول الدراسي

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "schedule_id",
      "subject": {
        "name": "Data Structures",
        "nameAr": "هياكل البيانات",
        "code": "CS301"
      },
      "instructor": { ... },
      "dayOfWeek": 2,
      "startTime": "09:00",
      "endTime": "10:30",
      "room": "A101",
      "building": "Building A"
    }
  ]
}
```

---

### Get Today Schedule
**GET** `/schedule/today`

الحصول على جدول اليوم الحالي

---

## 👨‍🏫 Doctors

### Get Doctors
**GET** `/doctors?department=علوم الحاسوب&search=محمد`

الحصول على قائمة الأساتذة

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "doctor_id",
      "firstName": "محمد",
      "lastName": "علي",
      "department": "علوم الحاسوب",
      "specialization": "شبكات الحاسوب",
      "phone": "0597123456",
      "office": "A205",
      "officeHours": "الاثنين والأربعاء 3-5 مساءً",
      "subjects": [ ... ]
    }
  ]
}
```

---

## 📄 Files

### Get Files
**GET** `/files?subject=subject_id&skip=0&limit=20`

الحصول على الملفات

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "file_id",
      "name": "ملزمة الفصل الأول.pdf",
      "description": "وصف الملف",
      "fileUrl": "https://...",
      "size": 2048576,
      "downloads": 45,
      "uploadedAt": "2026-05-20T10:00:00Z",
      "uploadedBy": { ... },
      "subject": { ... }
    }
  ],
  "pagination": { ... }
}
```

---

### Upload File
**POST** `/files/upload`

رفع ملف جديد

**Request:**
```json
{
  "name": "ملزمة الفصل الأول.pdf",
  "description": "وصف الملف",
  "fileUrl": "https://...",
  "fileType": "pdf",
  "size": 2048576,
  "subject": "subject_id"
}
```

---

## 📊 Grades

### Get My Grades
**GET** `/grades?semester=4&year=2026`

الحصول على درجاتي

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "grade_id",
      "subject": {
        "name": "Data Structures",
        "nameAr": "هياكل البيانات",
        "code": "CS301",
        "credits": 3
      },
      "midtermGrade": 85,
      "finalGrade": 92,
      "semester": 4,
      "year": 2026
    }
  ]
}
```

---

## ⚠️ Error Responses

### 400 Bad Request
```json
{
  "success": false,
  "message": "Invalid request"
}
```

### 401 Unauthorized
```json
{
  "success": false,
  "message": "No token provided" or "Invalid token"
}
```

### 404 Not Found
```json
{
  "success": false,
  "message": "Resource not found"
}
```

### 500 Server Error
```json
{
  "success": false,
  "message": "Server error"
}
```

---

**Documentation Version**: 1.0
**Last Updated**: May 25, 2026
