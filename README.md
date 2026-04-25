# MediMap — Pharmacy SaaS Prototype

A fully functional Flutter prototype of the MediMap Pharmacy SaaS Ecosystem.
Covers all 3 roles: **Patient**, **Admin**, and **Staff** — in one app.

---

## 🔑 Demo Login Credentials

| Role             | Field    | Value                 |
|------------------|----------|-----------------------|
| 🧑 Patient        | NIC      | `199012345678`        |
|                  | PIN      | `1234`                |
| 🏥 Pharmacy Admin | Email    | `admin@medplus.lk`   |
|                  | Password | `Admin@123`           |
| 👷 Pharmacy Staff | Email    | `staff@medplus.lk`   |
|                  | Password | `Staff@123`           |

> All 3 logins are shown as hints on each login screen.

---

## 🚀 Setup & Run

```bash
# 1. Get dependencies
cd pharmacy_saas
flutter pub get

# 2. Run on connected device / simulator
flutter run
```

**Requirements:** Flutter 3.16+ · Dart 3.2+ · Internet access (for map tiles + Google Fonts)

---

## 📱 Screen Guide

### Patient Flow
| Screen            | Description                                               |
|-------------------|-----------------------------------------------------------|
| Role Select       | Beautiful animated role cards — 3 options                |
| Patient Login     | NIC + PIN with biometric hint                            |
| Map (Home)        | OpenStreetMap with live pharmacy markers, filter chips   |
| Pharmacy Detail   | Rating, specialties, reviews, Send Request CTA           |
| Send Request      | Upload prescription photo + medicine notes               |
| My Requests       | Status filter + expandable timeline for each request     |
| Patient Profile   | Health card, QR code, stats, settings                    |

### Admin Flow
| Screen            | Description                                               |
|-------------------|-----------------------------------------------------------|
| Dashboard         | Stats grid, recent activity, leaderboard rank card       |
| Staff Management  | Staff slots bar, invite dialog, remove confirmation      |
| Billing           | Package card, revenue summary, plan comparison, history  |

### Staff Flow
| Screen            | Description                                               |
|-------------------|-----------------------------------------------------------|
| Request Dashboard | Urgency-color-coded list, quick Accept/Reject buttons    |
| Request Detail    | Time picker, Accept/Reject, Mark Ready, Mark Dispensed   |
| QR Scanner        | Animated scanner sim, patient info + allergy alert sheet |

---

## 🗂 File Structure

```
lib/
├── main.dart
├── config/
│   └── theme.dart          ← All colours, typography, decorations
├── data/
│   └── demo_data.dart      ← All demo users, pharmacies, requests
├── models/
│   └── models.dart         ← AppUser, Pharmacy, MedRequest, StaffMember
├── providers/
│   └── providers.dart      ← AuthProvider, RequestProvider
├── screens/
│   ├── splash_screen.dart
│   ├── auth/
│   │   ├── role_select_screen.dart
│   │   ├── patient_login_screen.dart
│   │   └── pharmacy_login_screen.dart
│   ├── patient/
│   │   ├── patient_main_screen.dart
│   │   ├── patient_home_screen.dart   ← OpenStreetMap
│   │   ├── pharmacy_detail_screen.dart
│   │   ├── send_request_screen.dart
│   │   ├── my_requests_screen.dart
│   │   └── patient_profile_screen.dart
│   ├── admin/
│   │   ├── admin_main_screen.dart
│   │   ├── admin_dashboard_screen.dart
│   │   ├── staff_management_screen.dart
│   │   └── billing_screen.dart
│   └── staff/
│       ├── staff_main_screen.dart
│       ├── staff_dashboard_screen.dart
│       ├── request_detail_screen.dart
│       └── scan_qr_screen.dart
└── widgets/
    └── widgets.dart        ← GradientButton, PharmacyCard, StatusBadge, StatsCard…
```

---

## 🎨 Design System

| Token            | Value                        | Usage                        |
|------------------|------------------------------|------------------------------|
| Patient Green    | `#065F46` → `#0D9488`        | Patient screens & map        |
| Admin Navy       | `#1E3A8A` → `#0891B2`        | Admin screens                |
| Staff Violet     | `#4C1D95` → `#BE185D`        | Staff screens & QR scanner   |
| Gold Accent      | `#F59E0B`                    | Ratings, warnings, badges    |
| Background       | `#F8F9FC`                    | App scaffold                 |
| Heading Font     | **Sora** (Google Fonts)      | Titles, stats                |
| Body Font        | **DM Sans** (Google Fonts)   | Body text, labels            |

---

## ✨ Added Features (Beyond Blueprint)

1. **Medicine Readiness Countdown** — "Ready in ~15 mins" live on request card
2. **Notification Bell** — In-app alert feed with unread badge
3. **Health Card** — Blood type, allergies on patient profile
4. **Pharmacy Leaderboard Rank** — "Rank #2 in Colombo" on admin dashboard
5. **Urgency Color Coding** — Red/Yellow/Green bars on staff request cards
6. **Allergy Alert on QR Scan** — Shows patient allergies at dispense moment
7. **Revenue Analytics** — Monthly revenue card + change % on admin dashboard
8. **Quick Action Buttons** — One-tap Accept/Reject directly from staff list

---

## 🏗 Tech Stack

| Layer       | Technology                              |
|-------------|----------------------------------------|
| Frontend    | Flutter (Dart) — iOS + Android         |
| State       | Provider                               |
| Map         | flutter_map + OpenStreetMap (no key)   |
| QR Code     | qr_flutter                             |
| Fonts       | google_fonts (Sora + DM Sans)          |
| Ratings     | flutter_rating_bar                     |

---

*Prototype v1.0 — For client presentation only. Not connected to a live backend.*
