# Signora – Legal Awareness

**App ID:** `com.signora.legalawareness`  
**Platform:** Flutter (Android)  
**Architecture:** Clean Architecture (Dart)

---

## Overview

**Signora – Legal Awareness** is a mobile application designed to make Indian laws, traffic rules, fundamental rights, and personal/cyber safety information accessible, clear, and actionable for everyday citizens.

---

## Objectives

- Educate users on **Indian Traffic Rules**, penalties, and road safety practices.
- Provide clear explanations of **Fundamental, Women's, Children's, and Consumer Rights**.
- Offer practical **Road, Personal, Cyber, and Emergency Safety Tips**.
- Enable quick **Search**, **Bookmarking**, **Interactive Quizzes**, and **Emergency Assistance** with verified Indian helpline numbers.

---

## Key Features

- **Home Dashboard:** Welcome banner with Signora branding, live search bar, category filters, and featured legal guides.
- **Bottom Navigation:** Seamless switching between **Home**, **Learn**, **Search**, **Saved**, and **Profile**.
- **Indian Traffic Rules:** Explanations, real-world examples, safety tips, and penalties under the Motor Vehicles Act.
- **Legal Rights:** Categorized guides for Fundamental, Women's, Children's, and Consumer Rights.
- **Safety Tips:** Actionable advice for Road, Personal, Cyber, and Emergency safety.
- **Live Search:** Filter across Traffic Signs, Legal Rights, Traffic Rules, and Safety Tips.
- **Learning Resources:** Educational articles, expandable FAQs, and official government portals/helplines.
- **Bookmarks:** Save and remove favourite legal guides.
- **Interactive Quiz:** Multiple-choice questions on Indian laws, traffic rules, and safety with instant feedback and score summary.
- **Emergency Assistance:** Quick-reference Indian emergency numbers (`112`, `100`, `108`, `1091`, `1098`, `1930`) and step-by-step guidance.
- **User Profile & Auth:** Profile editing, learning progress tracking, Firebase email/password authentication, and Firestore integration.
- **Notifications:** Legal awareness updates, learning reminders, and safety alerts.

---

## Project Structure

```text
Source-Code/
├── android/                 # Android configuration (com.signora.legalawareness)
├── assets/
│   ├── data/
│   ├── icons/               # App icon
│   └── images/              # Splash & branding logo
├── lib/
│   ├── constants/
│   ├── core/
│   │   ├── constants/
│   │   ├── error/
│   │   ├── theme/           # Blue-and-white Material 3 theme & animations
│   │   └── utils/
│   ├── features/home/       # Clean architecture home feature
│   ├── models/              # Data models (traffic rules, legal rights, safety tips, quiz)
│   ├── providers/           # State management (BookmarkProvider)
│   ├── screens/             # App screens (Splash, Navigation, Learn, Search, Saved, Profile, etc.)
│   ├── services/            # AuthService, FirestoreService, NotificationService
│   ├── widgets/             # Reusable UI widgets (RoundedInfoCard, ResponsiveLayout, AppStateWidgets)
│   └── main.dart
├── test/
│   └── widget_test.dart     # Widget & unit tests
└── pubspec.yaml
```

---

---

## Technical Workflow

```text
User → Flutter UI → Providers → Services → Firebase (Auth & Firestore)
```

1. **User:** Interacts with the app (browsing legal guides, searching, bookmarking, taking quizzes, or signing in).
2. **Flutter UI (`screens/` & `widgets/`):** Captures user input, renders responsive blue-and-white Material 3 cards, and displays loading, error, or empty states.
3. **Providers (`providers/`):** Manages reactive state (e.g., `BookmarkProvider`) and notifies UI listeners on updates.
4. **Services (`services/`):** Encapsulates business logic and external integrations (`AuthService`, `FirestoreService`, `NotificationService`).
5. **Firebase (`firebase_auth` & `cloud_firestore`):** Handles email/password authentication and securely stores user profiles, bookmarks, and quiz results.

---

## Getting Started

1. Navigate to `Source-Code/`:
   ```bash
   cd Source-Code
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Run tests:
   ```bash
   flutter test
   ```
