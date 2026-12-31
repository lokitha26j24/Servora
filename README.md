# Servora

A modern Flutter Android application providing citizens with unified access to essential government services, step-by-step application guides, local application tracking, community discussions, and profile management.

## Features

- **Onboarding & Authentication**
  - Splash screen with Servora branding and automatic session restoration
  - Welcome screen with Login, Register, and Guest access
  - Registration with validation (name, username, email, phone, password, confirm password) and duplicate account prevention
  - Login with validation, password visibility toggles, and forgot password action
  - Secure session persistence, restoration, logout, and stale-session cleanup
- **Civic Services Catalog**
  - Modern government-services Material 3 theme (light & dark)
  - Personalized Home Dashboard with welcome banner, quick actions, and category filters
  - Identity Services (Aadhaar, PAN, Voter ID), Certificates (Birth, Income), Welfare Schemes (Senior Welfare Grant, Student Scholarship), and Public Services (Water & Sanitation, Civic Grievance)
  - Global service search across title, description, category, eligibility, and required documents
  - Service detail screen with eligibility, required documents, numbered procedures, official links, and **Apply Now**
- **Applications & Tracking**
  - Interactive 4-step application guide (`Stepper`) with eligibility and document checklists
  - Reusable `PersonalDetailsForm` with validation and pre-fill from the active user profile
  - Application submission generating unique `SRV-YYYYMMDD-XXXXXX` reference numbers stored in SQLite
  - Application tracking by reference number with dates and clearly labelled **(Demo)** statuses
  - Application history displaying saved submissions with pull-to-refresh
- **Community & Profile**
  - Community discussions feed with author details, category filters, and reusable post cards
  - Create Post form with validation persisted in SQLite
  - In-app notifications with read/unread states and **Mark all read**
  - User profile with editable details (full name, email, phone), persistent updates, and logout
- **Responsive Layout**
  - `ResponsiveContainer` constrains content to a comfortable width on tablets and landscape screens

## Technologies

- **Framework:** Flutter (Material 3)
- **Language:** Dart
- **Platform:** Android
- **Local Database:** `sqflite` + `path`
- **Security:** `crypto` (salted iterative SHA-256 password hashing with `Random.secure()` salt and constant-time comparison)
- **Testing:** `flutter_test` (unit and widget tests with in-memory repositories)

## Project Architecture

```text
lib/
├── main.dart                     # App entry point
├── app/
│   └── app.dart                  # ServoraApp root widget & theme config
├── core/
│   ├── constants/                # Centralized app strings
│   ├── security/                 # PasswordHasher (salted SHA-256)
│   └── theme/                    # AppColors, AppTypography, AppTheme
├── models/                       # UserAccount, CivicService, ServiceApplication, CommunityPost
├── repositories/                 # SQLite & In-Memory repositories (User, Application, CommunityPost)
├── screens/                      # Splash, Welcome, Login, Register, Home, Detail, Guide, Form, Tracking, History, Community, CreatePost, Notifications, Profile
├── services/                     # AuthService, ApplicationService
├── storage/                      # AppDatabase (SQLite), SessionStorage
└── widgets/                      # ServoraHeader, ServiceCard, PersonalDetailsForm, CommunityPostCard, ServiceSearchDelegate, ResponsiveContainer
```

## Database Schema (`servora.db`, v4)

| Table | Purpose | Key Columns |
| --- | --- | --- |
| `users` | Registered citizen accounts | `id`, `full_name`, `username` (UNIQUE), `email` (UNIQUE), `phone`, `password_hash`, `created_at` |
| `sessions` | Single-row active session token | `id` (CHECK = 1), `token`, `username`, `created_at` |
| `applications` | Submitted service applications | `id`, `reference_number` (UNIQUE), `service_id`, `service_title`, `username`, `full_name`, `date_of_birth`, `email`, `phone`, `address`, `status`, `created_at` |
| `community_posts` | User-created community posts | `id` (PK), `title`, `body`, `author_name`, `author_role`, `category`, `posted_at_label`, `reply_count`, `helpful_count` |

> Note: Passwords are never stored in plain text or in session records.

## Technical Flow

```text
SplashScreen
   ├── (Valid session found) ──► HomeScreen
   └── (No session)          ──► WelcomeScreen
                                    ├── LoginScreen ──────────► HomeScreen
                                    ├── RegisterScreen ───────► LoginScreen
                                    └── Continue as Guest ────► HomeScreen

HomeScreen
   ├── ServiceCard / Search ──► ServiceDetailScreen ──► ApplicationGuideScreen ──► ApplicationFormScreen (SQLite)
   ├── Track Quick Action   ──► ApplicationTrackingScreen
   ├── History Quick Action ──► ApplicationHistoryScreen
   ├── Community Icon       ──► CommunityScreen ──► CreatePostScreen (SQLite)
   ├── Notifications Icon   ──► NotificationsScreen
   └── Profile Icon         ──► ProfileScreen (Edit & Save / Logout)
```

## Setup & Verification

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Run the app:**
   ```bash
   flutter run
   ```
3. **Format, analyze, and test:**
   ```bash
   dart format lib test
   flutter analyze lib test
   flutter test
   ```
