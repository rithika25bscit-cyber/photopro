# Photora — Public Photography Legal Awareness (India)

> **Platform:** Android & Web (Flutter, Material 3)  
> **Tagline:** *Know your lens. Know your law. Shoot responsibly.*  
> **Version:** `v1.0.0`  
> **Status:** Complete offline-first prototype

---

## Overview

**Photora** is a colourful, creative, offline-first Flutter application built to help photographers, vloggers, journalists, tourists, and everyday citizens understand **public photography laws, privacy ethics, and permit rules in India**.

Instead of dense legal PDFs, Photora uses vibrant India-inspired Material 3 gradients, color-coded status badges (**Allowed**, **Permit Needed**, **Consent Required**, **Restricted**), an interactive **"Can I Shoot Here?"** scenario checker, a gamified legal quiz, myth-vs-fact cards, and polite bilingual de-escalation scripts.

---

## Key Features

- **Colourful Home Hub:** Hero banner, interactive Quick Legal Pulse tiles, rotating **Law Byte** spotlight, Quick Action cards, and saved bookmarks preview.
- **Searchable Rights & Laws Guide:** 12 curated Indian legal topics covering:
  - Constitution of India — Article 19(1)(a) & 19(2)
  - Right to Privacy — Article 21 (*K.S. Puttaswamy v. Union of India, 2017*)
  - Streets, Parks & Public Markets
  - ASI Monuments & Heritage Sites (*AMASR Rules, 1959*)
  - Defence, Borders & Sensitive Sites (*Official Secrets Act, 1923*)
  - Drones & Aerial Photography (*DGCA Drone Rules, 2021 — Digital Sky*)
  - Railways, Metro & Airports
  - Online Sharing, Privacy & Voyeurism (*IT Act Sec. 66E & BNS Sec. 77*)
  - Photographing Children & Minors (*POCSO Act awareness*)
  - Copyright & Freedom of Panorama (*Copyright Act, 1957 — Sec. 52(1)(t) & (u)*)
  - Recording Police & Public Officials
  - Wildlife Sanctuaries & Forests (*Wild Life (Protection) Act, 1972*)
- **"Can I Shoot Here?" Scenario Checker:** Select Location + Purpose + Subject to get an instant color-coded verdict, legal citation, shutter checklist, and save checks offline.
- **Quiz & Myth Busters:** 10-question interactive legal awareness quiz with local high-score tracking plus 8 expandable Myth vs. Fact cards.
- **Field Toolkit & Pocket Rights Card:** High-contrast showable Pocket Rights Card, copyable polite de-escalation scripts (English & Hinglish), saved checks history, and official India helplines (`112`, `1930`, `181`, `1098`, `1363`).
- **Light & Dark Themes:** Toggleable Material 3 light (warm ivory canvas) and dark (midnight indigo canvas) themes persisted via `SharedPreferences`.

---

## Technology Used

| Category | Technology |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), custom Photora color system |
| **Offline Persistence** | `shared_preferences` (bookmarks, saved checks, quiz high score, theme) |
| **Testing** | `flutter_test` |
| **Version Control** | Git & GitHub (two-commit changelog progression) |

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── app.dart
│   │   ├── theme/app_theme.dart
│   │   ├── models/
│   │   │   ├── law_topic.dart
│   │   │   ├── scenario_check.dart
│   │   │   └── quiz_item.dart
│   │   ├── data/photora_data.dart
│   │   ├── services/storage_service.dart
│   │   ├── widgets/
│   │   │   ├── gradient_card.dart
│   │   │   ├── status_badge.dart
│   │   │   └── law_detail_sheet.dart
│   │   └── screens/
│   │       ├── home_screen.dart
│   │       ├── laws_screen.dart
│   │       ├── checker_screen.dart
│   │       ├── quiz_screen.dart
│   │       └── toolkit_screen.dart
│   └── test/widget_test.dart
├── apk/
├── assets/
├── CHANGELOG.md
└── README.md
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

Photora provides general educational awareness about public photography laws and ethics in India. It does not constitute formal legal advice. Local rules, ASI/forest notifications, and security advisories may change — always check official government portals or consult a qualified advocate for legal matters.
