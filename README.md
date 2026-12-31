# Photora — Public Photography Legal Awareness (India)

> **Platform:** Android & Web (Flutter, Material 3)  
> **Tagline:** *Know your lens. Know your law. Shoot responsibly.*  
> **Version:** `v1.0.0`  
> **Design:** Purple, Pink, Blue & Orange Gradients with Frosted Glassmorphism (Light & Dark Mode)  
> **Status:** Complete offline-first mobile app

---

## Overview

**Photora** is a colourful, creative, offline-first Flutter application built to help photographers, vloggers, journalists, students, tourists, and everyday citizens understand **public photography laws, privacy ethics, and permit rules in India**.

Instead of dense legal PDFs, Photora pairs vibrant glassmorphic UI with plain-English **“In Simple Words”** summaries, relatable Indian examples, interactive checkers, awareness games, progress tracking, achievement badges, and safe lawful guidance.

---

## Key Features

- **Animated Splash Screen:** Shifting gradient backdrop, bokeh orbs, floating Polaroid-style photography cards, custom vector camera logo with rotating aperture blades, shutter flash pulse, and `Skip` button.
- **Auth & Guest Flow:** Gradient **Login**, **Sign Up** (with Responsible Photography Pledge), and **Guest Login** pages with offline session persistence via `SharedPreferences`.
- **Modern Home Dashboard:**
  - **Smart Search** with live autocomplete & trending topic chips searching both legal guides and real-life situations.
  - **6 Colourful Categories Grid** (`Street`, `Public Events`, `Privacy`, `Social Media`, `Restrictions`, `Commercial`).
  - **Daily Legal Awareness Tips** rotating by day-of-year with one-tap **Share Tip** copy sheet.
  - **Quick Legal Pulse**, **Quiz Challenge** banner, **Field Tips** carousel, **Know Your Rights** banner, and **Profile** quick sheet.
- **Rights & Laws Guide (15 Topics):** Plain-English explanations, real-life examples, legal citations, Do's/Don'ts, bookmarks, and **Mark Lesson as Complete** tracking — including dedicated rules for **Airports (BCAS/CISF)**, **Hospitals (Art. 21)**, **Railway Stations & Metro**, **Courtrooms & Polling Booths**, **Defence/OSA**, **DGCA Drones**, **ASI Monuments**, **POCSO/Minors**, **Copyright / Freedom of Panorama**, and **Wildlife**.
- **“Can I Shoot Here?” Checker + 15 Real-Life Situations:** Instant color-coded verdict (`Allowed`, `Permit`, `Consent`, `Restricted`) plus 15 filterable everyday Indian scenarios.
- **Interactive Play Tab (4 Modes):**
  - **Legal Quiz** with live streak counter, shareable score card, high score tracking, and full answer review.
  - **Myth vs Fact** deck with **15 myths**, decoded progress bar, and **Reveal All / Collapse All**.
  - **“Legal or Illegal?”** rapid-fire 12-round photography awareness game.
  - **“What Would You Do?” (WWYD)** 8-scenario ethical decision-making game with graduated points (`+10` / `+4` / `0`).
- **Field Toolkit, Profile & Safety:**
  - **Profile & Settings:** Member/Guest badge, live stats, **Dark Mode** switch, and 3 persisted **Notification** toggles (*Daily Legal Tips*, *Quiz Streak Reminders*, *Law & Safety Alerts*).
  - **Progress Tracker:** Completed lessons mastery bar and timestamped quiz history.
  - **Badges & Rewards:** 8 unlockable animated badges with XP tier progression.
  - **Know Your Rights**, **Privacy & Consent Hub** (interactive pre-post checklist + bilingual consent card), **Help & Guidance** (5-step safe & lawful guide + solo shoot check-in text + FAQ), **Legal Reference Library** (12 verified `.gov.in` / `.nic.in` portals), **Polite De-Escalation Scripts**, and **Official India Helplines** (`112`, `1930`, `181`, `1098`, `1363`).

---

## Technology Used

| Category | Technology |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), `BackdropFilter` Glassmorphism, Custom Gradients |
| **Offline Persistence** | `shared_preferences` (accounts, session, bookmarks, checks, lessons, quiz history, theme, notifications) |
| **Testing** | `flutter_test` |
| **Version Control** | Git & GitHub (two-commit changelog progression) |

---

## Project Structure

```text
Photora/
│
├── Source-Code/
│   ├── android/
│   ├── web/
│   ├── assets/
│   │   ├── images/
│   │   ├── icons/
│   │   └── fonts/
│   │
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/
│   │   ├── widgets/
│   │   ├── models/
│   │   ├── services/
│   │   ├── utils/
│   │   └── theme/
│   │
│   ├── test/
│   ├── pubspec.yaml
│   └── analysis_options.yaml
│
├── README.md
└── LICENSE
```

---

## How to Run

```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
```

To build a release APK:

```bash
cd Source-Code
flutter build apk --release
```

---

## Legal Disclaimer

Photora provides general educational awareness about public photography laws and ethics in India. It does not constitute formal legal advice. Local rules, ASI/forest notifications, and security advisories may change — always verify official government portals or consult a qualified advocate for legal matters.
