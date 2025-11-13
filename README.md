# 🎓 SchoolLoop+ - School-branded EdTech Platform

[![Flutter](https://img.shields.io/badge/Flutter-3.35.4-blue)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9.2-blue)](https://dart.dev)
[![License](https://img.shields.io/badge/License-Proprietary-red)]()

**SchoolLoop+** is a comprehensive school-branded mobile & web platform that combines curriculum-aligned micro-learning, AI personal tutor, gamified school-managed incentives, and powerful analytics — sold as a school SaaS subscription.

---

## 🚀 **Live Demo**

**Web Preview:** [https://5060-ih5hvqxay3ldy4vcqke60-2e77fc33.sandbox.novita.ai](https://5060-ih5hvqxay3ldy4vcqke60-2e77fc33.sandbox.novita.ai)

### **Demo Login Credentials**

| Role | Student ID | PIN | Profile |
|------|------------|-----|---------|
| **Student** | `GF2024001` | `1234` | Arjun Sharma, Grade 8-A |
| **Teacher** | `GF_T_001` | `5678` | Mrs. Priya Mehta |
| **Parent** | `GF_P_001` | `9999` | Mr. Rajesh Sharma (Premium) |

---

## ✨ **Key Features**

### 🎯 **Student Learner Hub**
- **Dashboard** with streak tracking and points display
- **Micro-lessons** (5-12 min) aligned to NCERT/CBSE curriculum
- **Interactive quizzes** with auto-grading and instant feedback
- **Portfolio** to showcase completed lessons and badges
- **Leaderboard** for class/school-wide competition

### 👩‍🏫 **Teacher Dashboard**
- Class management and student progress tracking
- Assignment creation and distribution
- Analytics dashboard with learning outcomes
- AI lesson creation assistant (Phase 2)

### 👨‍👩‍👧 **Parent Portal**
- Real-time student progress visibility
- Portfolio highlights and achievements
- Two-way messaging with teachers (Phase 2)
- Premium account features

### 🏫 **School Admin Panel**
- School branding customization (logo, colors, motto)
- User provisioning and seat management
- School-wide analytics and reports
- Incentives engine for reward management

---

## 📚 **Sample Curriculum Content**

**6 Demo Lessons Included:**
- **Grade 5 Math:** Introduction to Fractions
- **Grade 8 Math:** Linear Equations in One Variable
- **Grade 6 Science:** The Solar System
- **Grade 7 English:** Parts of Speech - Nouns

**Content aligned to:**
- NCERT (National Council of Educational Research and Training)
- CBSE (Central Board of Secondary Education)

---

## 🎮 **Gamification Features**

- 🔥 **Streak tracking** - Daily login and completion streaks
- ⭐ **Points system** - Earn points for completing lessons and quizzes
- 🏆 **Badges** - Achievement unlocks (First Steps, Century, Math Master, etc.)
- 📊 **Leaderboard** - Class/school-wide rankings
- 🎁 **Rewards** - School-managed tokens redeemable for physical rewards

---

## 💰 **Monetization Model**

### **Core School SaaS License**
- ₹50 per student/month (₹600/year)
- Includes full platform access for school

### **Parent Premium (Optional)**
- ₹150 per family/month
- Enhanced analytics, deep dive reports, premium courses

### **Add-ons**
- Advanced analytics: ₹30/student/month
- AI Tutor module: Custom pricing
- Integration services: One-time setup fees

**Example Revenue:** 100 schools × 500 students = **₹3 crore ARR** (base license only)

---

## 🛠️ **Technical Stack**

### **Frontend**
- **Flutter 3.35.4** - Cross-platform framework (Android + Web)
- **Dart 3.9.2** - Programming language
- **Material Design 3** - UI design system

### **State Management**
- **Provider 6.1.5+1** - State management pattern

### **Local Storage**
- **Hive 2.2.3** - Local document database
- **SharedPreferences 2.5.3** - Key-value storage
- **hive_flutter 1.1.0** - Hive Flutter integration

### **Backend (Phase 2)**
- Firebase Firestore - Cloud database
- Firebase Auth - Authentication
- Firebase Storage - File storage
- Firebase Analytics - Usage tracking

---

## 📁 **Project Structure**

```
lib/
├── main.dart                 # App entry point + splash screen
├── models/                   # Data models
│   ├── user.dart            # User/Student/Teacher/Parent
│   ├── school.dart          # School profile & branding
│   ├── lesson.dart          # Lesson content & quiz
│   └── progress.dart        # Learning progress & badges
├── services/                 # Business logic
│   ├── database_service.dart # Hive local DB management
│   └── auth_service.dart     # Student ID + PIN authentication
└── screens/                  # UI screens
    ├── login_screen.dart
    ├── student_dashboard.dart
    ├── lessons_screen.dart
    ├── lesson_detail_screen.dart
    ├── portfolio_screen.dart
    ├── leaderboard_screen.dart
    ├── teacher_dashboard.dart
    └── parent_dashboard.dart
```

---

## 🚀 **Getting Started**

### **Prerequisites**
- Flutter SDK 3.35.4+
- Dart SDK 3.9.2+
- Android Studio / VS Code
- Git

### **Installation**

1. **Clone the repository**
```bash
git clone https://github.com/rajujagdeesh5-ui/Schoolloop.git
cd Schoolloop
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**

**Web:**
```bash
flutter run -d chrome
```

**Android:**
```bash
flutter run -d <device_id>
```

4. **Build for production**

**Web:**
```bash
flutter build web --release
```

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle (for Play Store):**
```bash
flutter build appbundle --release
```

---

## 🧪 **Testing**

### **Run all tests**
```bash
flutter test
```

### **Run with coverage**
```bash
flutter test --coverage
```

### **Analyze code quality**
```bash
flutter analyze
```

---

## 🎯 **Demo School Configuration**

**Greenfield International School, Mumbai**
- **Motto:** "Excellence in Education, Character in Life"
- **Colors:** Blue (#2196F3) / Amber (#FFC107)
- **Grades:** K, 5, 6, 7, 8, 9, 10
- **Total Students:** 450
- **Total Teachers:** 45

---

## 📊 **Database Schema**

### **Collections**
- `users` - Student, teacher, parent profiles
- `schools` - School configuration & branding
- `lessons` - Curriculum content library
- `progress` - Student learning progress tracking
- `badges` - Achievement definitions
- `student_badges` - Earned badges tracking
- `assignments` - (Reserved for Phase 2)

---

## 🔐 **Authentication**

**Student ID + PIN System**
- 4-digit PIN for secure, school-friendly login
- No email/password required for students
- Role-based routing (Student/Teacher/Parent)
- Session persistence with SharedPreferences

---

## 🎨 **School Branding Customization**

Schools can customize:
- ✅ School name and logo
- ✅ Primary and secondary colors
- ✅ School motto
- ✅ Supported grade levels
- ✅ Custom badges and rewards

---

## 🔮 **Roadmap**

### **Phase 2 (Q2 2025)**
- [ ] AI Tutor with Gemini API integration
- [ ] Teacher-controlled AI guardrails
- [ ] Rewards engine with physical redemption
- [ ] Advanced analytics dashboard
- [ ] SIS/MIS integration

### **Phase 3 (Q3 2025)**
- [ ] Content marketplace (third-party courses)
- [ ] Multi-language support (Hindi, regional languages)
- [ ] Video lesson integration
- [ ] Parent mobile app (iOS)
- [ ] Predictive analytics & risk alerts

### **Phase 4 (Q4 2025)**
- [ ] District-level features
- [ ] API for third-party integrations
- [ ] White-label solutions
- [ ] International curriculum support

---

## 📈 **Key Metrics Tracked**

- Daily Active Users (DAU) / Monthly Active Users (MAU)
- Lesson completion rates
- Quiz scores and time spent
- Student engagement (streak, points)
- Parent portal usage
- Teacher activity (assignments created)

---

## 🏆 **Competitive Advantages**

✅ **School-controlled gamification** - Not just virtual points, real school rewards  
✅ **AI but safe & admin-controlled** - Teacher-approved AI responses  
✅ **Outcome linking** - Portfolio + assessments mapped to learning standards  
✅ **SaaS & district friendly** - Per-student/year licensing  
✅ **Multi-role platform** - Student, teacher, parent, admin in one app  

---

## 🤝 **Contributing**

This is a proprietary project. Contributions are limited to authorized team members only.

For feature requests or bug reports, please contact the development team.

---

## 📄 **License**

Copyright © 2025 SchoolLoop+. All rights reserved.

This is proprietary software. Unauthorized copying, distribution, or use is strictly prohibited.

---

## 📞 **Contact & Support**

- **GitHub Repository:** [https://github.com/rajujagdeesh5-ui/Schoolloop](https://github.com/rajujagdeesh5-ui/Schoolloop)
- **Issues:** [GitHub Issues](https://github.com/rajujagdeesh5-ui/Schoolloop/issues)

---

## 🙏 **Acknowledgments**

- Flutter team for the amazing framework
- NCERT/CBSE for curriculum guidelines
- Demo school: Greenfield International School, Mumbai
- All pilot school partners

---

**Built with ❤️ for Indian schools**

*Transforming education through technology, one school at a time.*

---

## 🎯 **Quick Start Guide**

1. **Access the web demo:** [Live Demo Link](https://5060-ih5hvqxay3ldy4vcqke60-2e77fc33.sandbox.novita.ai)
2. **Login as student:** GF2024001 / 1234
3. **Explore lessons:** Navigate to Lessons → Mathematics
4. **Complete a lesson:** Take the quiz and see your points
5. **Check portfolio:** View your achievements and badges
6. **See leaderboard:** Compare your ranking

**Welcome to the future of school education! 🚀**
