# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [a55921b] - 2026-12-31 15:05:00 IST

- **Progression**: `8d737db` --> `297ecfc` --> `a55921b`
- **Old Commit Hash**: `8d737db`
- **New Commit Hash**: `a55921b`
- **Timestamp (IST)**: `2026-12-31 15:05:00 IST`
- **Commit Message**: `docs(readme): add Photora project folder structure`

### Progression Summary
Added a clean **Project Structure** tree diagram to `README.md` documenting `Source-Code/` (`android/`, `web/`, `assets/`, `lib/`, `test/`, `pubspec.yaml`, `analysis_options.yaml`), `README.md`, and `LICENSE`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
Only `README.md` was modified for this documentation update.

---

## [8d737db] - 2026-12-31 14:58:00 IST

- **Progression**: `2cf1960` --> `1f355d3` --> `8d737db`
- **Old Commit Hash**: `2cf1960`
- **New Commit Hash**: `8d737db`
- **Timestamp (IST)**: `2026-12-31 14:58:00 IST`
- **Commit Message**: `fix(ui,test): wrap GlassSurface child in transparent Material and mock prefs in tests`

### Progression Summary
Installed **Flutter 3.50.4** (Dart 3.14.4), **Microsoft OpenJDK 17**, and **Android SDK** (`platform-tools`, `android-35`, `android-36`, `build-tools 36.0.0`, `CMake 3.22.1`) in `D:\dev\`.
Fixed `GlassSurface` by wrapping its child in `Material(type: MaterialType.transparency)` so `ListTile` ink splashes and backgrounds render cleanly without Flutter assertions.
Updated `test/widget_test.dart` with `SharedPreferences.setMockInitialValues({})` and `ensureVisible` scrolling so all **5/5 tests pass**, verified `flutter analyze` (**0 issues**), and built the release APK (`apk/photora-1.0.0.apk`, **49.22 MB**).

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
Only `glass_surface.dart`, `widget_test.dart`, and `pubspec.lock` were committed; the compiled 49.22 MB release APK is kept locally in `apk/photora-1.0.0.apk`.

---

## [2cf1960] - 2026-12-31 13:22:00 IST

- **Progression**: `f840a9a` --> `81d099d` --> `2cf1960`
- **Old Commit Hash**: `f840a9a`
- **New Commit Hash**: `2cf1960`
- **Timestamp (IST)**: `2026-12-31 13:22:00 IST`
- **Commit Message**: `fix(android): update namespace, applicationId, and MainActivity package to com.example.photora`

### Progression Summary
Updated Android `namespace` and `applicationId` in `Source-Code/android/app/build.gradle.kts` from `com.example.rainwater_calculator` to `com.example.photora`.
Moved `MainActivity.kt` to `com/example/photora/MainActivity.kt` and updated its Kotlin package declaration to match.
Checked the local toolchain (`flutter`, `dart`, `java`, `javac`, `adb`): all are missing on this machine, so the release `.apk` could not be compiled here.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
Only Android configuration and package files were updated for this commit.
APK compilation requires installing Flutter SDK, Android SDK, and JDK 17 locally or running the build in CI.

---

## [f840a9a] - 2026-12-31 13:18:30 IST

- **Progression**: `2689383` --> `f434e91` --> `f840a9a`
- **Old Commit Hash**: `2689383`
- **New Commit Hash**: `f840a9a`
- **Timestamp (IST)**: `2026-12-31 13:18:30 IST`
- **Commit Message**: `fix(audit): fix auth import path, guard mobile chip overflow, and update tests & docs`

### Progression Summary
Ran a full static audit across all **38 Dart files** in `Source-Code/lib/`, verifying balanced braces/parentheses and zero leftover template references.
Fixed a compile-breaking relative import in `Source-Code/lib/screens/auth/auth_backdrop.dart` (`../theme/app_theme.dart` → `../../theme/app_theme.dart`) and re-verified **0 broken imports**.
Replaced the quiz result chip `Row` in `QuizScreen` with a responsive `Wrap` to prevent horizontal overflow on narrow mobile screens.
Added dataset completeness assertions to `test/widget_test.dart` and updated `README.md` to document all completed Photora features.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All audit fixes, responsive guards, tests, and documentation updates were applied cleanly in the repository.
Flutter SDK is not installed in this environment, so `flutter analyze`, `flutter test`, and APK builds were not run locally.

---

## [2689383] - 2026-12-31 13:17:00 IST

- **Progression**: `e0d241e` --> `0f0ccd3` --> `2689383`
- **Old Commit Hash**: `e0d241e`
- **New Commit Hash**: `2689383`
- **Timestamp (IST)**: `2026-12-31 13:17:00 IST`
- **Commit Message**: `feat(help): add Help and Guidance section with safe and lawful next steps`

### Progression Summary
Created `HelpGuidanceSection` (`Source-Code/lib/widgets/help_guidance_section.dart`) featuring a clear **5-step Safe & Lawful Guide** (*Pause & lower camera*, *Verify zone type*, *State purpose & ID*, *Cooperate with lawful directions*, *Seek official help*).
Added a one-tap copyable **Solo Shoot Check-In Text** for sharing your location with family or friends, plus an interactive **Quick Help FAQ** accordion answering common real-world questions.
Integrated `HelpGuidanceSection` inside `ToolkitScreen` right above the Legal Reference Library.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All help and guidance UI components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [e0d241e] - 2026-12-31 13:15:30 IST

- **Progression**: `97bf378` --> `e0d241e`
- **Old Commit Hash**: `97bf378`
- **New Commit Hash**: `e0d241e`
- **Timestamp (IST)**: `2026-12-31 13:15:30 IST`
- **Commit Message**: `feat(profile): add user profile, settings, dark mode toggle, and notification prefs`

### Progression Summary
Created `ProfileSettingsSection` (`Source-Code/lib/widgets/profile_settings_section.dart`) with a glassmorphic user profile header (gradient avatar ring, Member/Guest badge, role/city/email, and live stats for `Lessons`, `Quizzes`, `Saved`, and `Best`).
Added an **Appearance** dark mode switch and a **Notifications** section with three persisted toggles (`Daily Legal Tips`, `Quiz Streak Reminders`, `Law & Safety Alerts`) backed by `StorageService` via `SharedPreferences`.
Wired preferences and sign-out actions through `PhotoraApp` and replaced the basic profile card in `ToolkitScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All profile, settings, dark mode, and notification preference updates were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [97bf378] - 2026-12-31 13:12:00 IST

- **Progression**: `797d8ef` --> `e624a38` --> `97bf378`
- **Old Commit Hash**: `797d8ef`
- **New Commit Hash**: `97bf378`
- **Timestamp (IST)**: `2026-12-31 13:12:00 IST`
- **Commit Message**: `feat(rewards): add animated achievement badges, XP tier card, and unlock dialogs`

### Progression Summary
Created `AchievementsSection` (`Source-Code/lib/widgets/achievements_section.dart`) featuring 8 unlockable photography law badges (`First Lesson`, `Bookworm`, `Field Scout`, `Quiz Starter`, `High Scorer`, `Halfway Hero`, `Quiz Veteran`, `Law Master`) with XP rewards.
Added a gradient **XP Tier Card** (`Rookie Lens` → `Active Explorer` → `Rights Guardian` → `Photora Master`) with animated progress bar, staggered elastic badge entrances, and tappable badge unlock popups.
Integrated `AchievementsSection` inside `ToolkitScreen` below `ProgressTrackerSection`, wired with live bookmark counts in `PhotoraApp`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All achievement badge components and wiring were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [797d8ef] - 2026-12-31 13:11:00 IST

- **Progression**: `06ee47b` --> `25f4110` --> `797d8ef`
- **Old Commit Hash**: `06ee47b`
- **New Commit Hash**: `797d8ef`
- **Timestamp (IST)**: `2026-12-31 13:11:00 IST`
- **Commit Message**: `feat(progress): add offline progress tracker with completed lessons and quiz history`

### Progression Summary
Added `QuizAttempt` model and extended `StorageService` with `SharedPreferences` persistence for **completed lessons** (`photora_completed_lessons_v1`) and **quiz history** (`photora_quiz_history_v1`, latest 15 attempts).
Added a **Mark Lesson as Complete / Lesson Completed** toggle button inside `LawDetailSheet`, wired through `LawsScreen` and `PhotoraApp`.
Created `ProgressTrackerSection` (`Source-Code/lib/widgets/progress_tracker_section.dart`) with a mastery progress banner, summary stats (`Lessons`, `Quizzes`, `Best Score`), timestamped quiz attempt history cards, and a **Clear** button, integrated inside `ToolkitScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All progress tracking models, persistence, and UI components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [06ee47b] - 2026-12-31 13:09:30 IST

- **Progression**: `db997bd` --> `df01222` --> `06ee47b`
- **Old Commit Hash**: `db997bd`
- **New Commit Hash**: `06ee47b`
- **Timestamp (IST)**: `2026-12-31 13:09:30 IST`
- **Commit Message**: `feat(game): add What Would You Do scenario-based learning game`

### Progression Summary
Created `WhatWouldYouDoGame` (`Source-Code/lib/widgets/what_would_you_do_game.dart`) with 8 realistic Indian photography decision scenarios (vendor deletion request, mall security, airport CISF check, children in park, drone near fort, road accident ethics, commercial billboard release, and police barricade).
Each choice awards graduated points (**+10 Best**, **+4 Risky**, **0 Wrong**) with instant color-coded feedback and legal citations, finishing with a rank badge (`Responsible Pro!`, `Aware Explorer!`) and **Share Score** clipboard copy.
Integrated as the 4th segment (`Quiz` | `Myths` | `Game` | `WWYD`) inside `QuizScreen`'s `SegmentedButton`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All game components and QuizScreen wiring were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [db997bd] - 2026-12-31 13:08:00 IST

- **Progression**: `6285c98` --> `d4db694` --> `db997bd`
- **Old Commit Hash**: `6285c98`
- **New Commit Hash**: `db997bd`
- **Timestamp (IST)**: `2026-12-31 13:08:00 IST`
- **Commit Message**: `feat(game): add Legal or Illegal rapid-fire photography awareness game`

### Progression Summary
Created `LegalOrIllegalGame` (`Source-Code/lib/widgets/legal_or_illegal_game.dart`) featuring 12 rapid-fire Indian photography scenarios with big **LEGAL** and **ILLEGAL** decision buttons, progress bar, live score, and `🔥` streak counter.
Added instant glassmorphic verdict feedback explaining the exact reason and legal citation after each choice, plus a final score card with rank badge (`Legal Lens Master!`, `Smart Street Shooter!`) and **Share Result** clipboard copy.
Integrated the game as a third mode (`Quiz` | `Myths` | `Game`) inside `QuizScreen`'s `SegmentedButton`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All game code and QuizScreen tab wiring were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [6285c98] - 2026-12-31 13:06:30 IST

- **Progression**: `ea33be8` --> `146859b` --> `6285c98`
- **Old Commit Hash**: `ea33be8`
- **New Commit Hash**: `6285c98`
- **Timestamp (IST)**: `2026-12-31 13:06:30 IST`
- **Commit Message**: `feat(quiz): enhance 10-question quiz with streak, share score, and full answer review`

### Progression Summary
Upgraded the existing 10-question interactive **Legal Quiz** in `QuizScreen` with live answer streak badges (`🔥 X streak`), best-streak tracking, and a `Share Score` button that copies the formatted score card to clipboard.
Redesigned the Final Score card with the 4-stop `heroGradient` and summary chips (`Correct`, `Wrong`, `Streak`).
Added a complete **Answer Review (10 Questions)** glassmorphic list below the score card displaying each question, right/wrong status, correct answer, plain-English explanation, and legal citation.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All quiz enhancements were applied directly in `Source-Code/lib/screens/quiz_screen.dart`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [ea33be8] - 2026-12-31 13:04:00 IST

- **Progression**: `b1a2567` --> `c7773f3` --> `ea33be8`
- **Old Commit Hash**: `b1a2567`
- **New Commit Hash**: `ea33be8`
- **Timestamp (IST)**: `2026-12-31 13:04:00 IST`
- **Commit Message**: `feat(library): add legal reference library with verified Indian law portals`

### Progression Summary
Created `LegalLibraryData` (`Source-Code/lib/data/legal_library_data.dart`) containing **12 verified Indian government portals and statutory repositories** across `Statutes`, `Aviation & Drones`, `Heritage & Wildlife`, and `Safety & Rights` (Constitution of India, India Code, Copyright Office, DGCA Digital Sky, DGCA, BCAS, ASI, MoEFCC, Indian Railways, Cyber Crime Portal, ECI, and NCPCR).
Built `LegalLibrarySection` (`Source-Code/lib/widgets/legal_library_section.dart`) with category filter chips, `OFFICIAL` verification badge, glassmorphic cards, and tap-to-copy official `.gov.in` / `.nic.in` links.
Integrated `LegalLibrarySection` inside `ToolkitScreen` right above the educational legal disclaimer.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All reference library data and UI components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [64dbef7] - 2026-12-31 13:05:00 IST

- **Progression**: `ea33be8` --> `146859b` --> `64dbef7`
- **Old Commit Hash**: `ea33be8`
- **New Commit Hash**: `64dbef7`
- **Timestamp (IST)**: `2026-12-31 13:05:00 IST`
- **Commit Message**: `feat(quiz): expand interactive legal awareness quiz to 30 questions`

### Progression Summary
Expanded `PhotoraData.quizQuestions` from 10 to **30 interactive legal awareness questions** covering Article 19(1)(a)/19(2), Article 21 privacy, BCAS/CISF airport rules, polling booths, Railways & Metro, BNS Sec. 77, malls, DGCA Drone Rules (400 ft AGL & UIN), model releases, hospitals, copyright & RAW proof, ASI flash rules, helplines (`112`, `1098`, `1930`), police distance, boarding pass safety, wildlife laws, and polite ethics.
Each question includes 4 choices, live score tracking, detailed plain-English explanations, and legal citations inside `QuizScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All new quiz questions and explanations were added directly in `Source-Code/lib/data/photora_data.dart`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [ea33be8] - 2026-12-31 13:04:00 IST

- **Progression**: `b1a2567` --> `c7773f3` --> `ea33be8`
- **Old Commit Hash**: `b1a2567`
- **New Commit Hash**: `ea33be8`
- **Timestamp (IST)**: `2026-12-31 13:04:00 IST`
- **Commit Message**: `feat(library): add legal reference library with verified Indian law portals`

### Progression Summary
Created `LegalLibraryData` (`Source-Code/lib/data/legal_library_data.dart`) containing **12 verified Indian government portals and statutory repositories** across `Statutes`, `Aviation & Drones`, `Heritage & Wildlife`, and `Safety & Rights` (Constitution of India, India Code, Copyright Office, DGCA Digital Sky, DGCA, BCAS, ASI, MoEFCC, Indian Railways, Cyber Crime Portal, ECI, and NCPCR).
Built `LegalLibrarySection` (`Source-Code/lib/widgets/legal_library_section.dart`) with category filter chips, `OFFICIAL` verification badge, glassmorphic cards, and tap-to-copy official `.gov.in` / `.nic.in` links.
Integrated `LegalLibrarySection` inside `ToolkitScreen` right above the educational legal disclaimer.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All reference library data and UI components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [b1a2567] - 2026-12-31 13:02:30 IST

- **Progression**: `2dc452e` --> `fc99ca9` --> `b1a2567`
- **Old Commit Hash**: `2dc452e`
- **New Commit Hash**: `b1a2567`
- **Timestamp (IST)**: `2026-12-31 13:02:30 IST`
- **Commit Message**: `feat(home): add smart search with topic suggestions and shareable daily legal tips`

### Progression Summary
Created `SmartSearchWidget` (`Source-Code/lib/widgets/smart_search_widget.dart`) with dynamic instant topic suggestions (`Airport`, `ASI Monument`, `Drone`, `Hospital`, `Metro`, `Children`, `Privacy`, `Police`, `Copyright`, `Commercial`, plus live tag autocomplete) that searches both **Legal Guides** and **15 Real-Life Situations**.
Created `DailyTipsCard` (`Source-Code/lib/widgets/daily_tips_card.dart`) displaying a day-of-year rotating Indian photography law tip with Previous/Next browsing and a **Share Tip** bottom sheet that formats and copies the tip for WhatsApp, Instagram, or X.
Integrated both widgets into `HomeScreen` and removed the superseded inline search/Law Byte state.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All smart search and daily tips components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [2dc452e] - 2026-12-31 12:59:00 IST

- **Progression**: `802be8a` --> `f8a2cfa` --> `2dc452e`
- **Old Commit Hash**: `802be8a`
- **New Commit Hash**: `2dc452e`
- **Timestamp (IST)**: `2026-12-31 12:59:00 IST`
- **Commit Message**: `feat(content): add 15 interactive Myth vs Fact cards and 6 colourful categories`

### Progression Summary
Expanded `PhotoraData.myths` from 8 to **15 Myth vs. Fact examples** covering children/minors, airports, Metros, hospitals, polling booths, social media reposting, and wildlife GPS metadata.
Upgraded the Myth vs. Fact tab in `QuizScreen` into an interactive glassmorphic deck with a live **X / 15 DECODED** progress tracker, **Reveal All / Collapse All** button, and smooth `AnimatedCrossFade` reveals.
Replaced the Home category row with a vibrant 2-column grid of **6 Colourful Categories** (`Street`, `Public Events`, `Privacy`, `Social Media`, `Restrictions`, `Commercial`) and updated `LawsScreen` filter logic to map each category accurately.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All Myth vs. Fact and category updates were applied directly in `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [802be8a] - 2026-12-31 12:34:00 IST

- **Progression**: `79dd7b0` --> `4390ea1` --> `802be8a`
- **Old Commit Hash**: `79dd7b0`
- **New Commit Hash**: `802be8a`
- **Timestamp (IST)**: `2026-12-31 12:34:00 IST`
- **Commit Message**: `feat(scenarios): add 15 real-life Indian photography situations with explanations`

### Progression Summary
Added `RealLifeSituationsData` (`Source-Code/lib/data/real_life_situations.dart`) with 15 everyday Indian photography scenarios spanning beaches, ASI monuments, street vendors, parks/children, airports, Metros, railways, hospitals, military bases, drones, malls, public sculptures, polling booths, wildlife safaris, and commercial ads.
Built `RealLifeSituationsSection` (`Source-Code/lib/widgets/real_life_situations_section.dart`) with status filter chips (`All`, `Allowed`, `Permit`, `Consent`, `Restricted`) and expandable glassmorphic explanation cards.
Integrated `RealLifeSituationsSection` directly inside `CheckerScreen` below the interactive scenario checker.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All real-life scenario data and UI components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [79dd7b0] - 2026-12-31 12:32:00 IST

- **Progression**: `90f03cb` --> `3415072` --> `79dd7b0`
- **Old Commit Hash**: `90f03cb`
- **New Commit Hash**: `79dd7b0`
- **Timestamp (IST)**: `2026-12-31 12:32:00 IST`
- **Commit Message**: `feat(laws): add dedicated rules for airports, hospitals, railways, and restricted places`

### Progression Summary
Split and expanded the transit/restricted guidance in `photora_data.dart` into clear, dedicated legal awareness guides (bringing total topics from 12 to 15).
Added **Airports & Security Checkpoints** (BCAS/CISF rules, immigration, X-ray lanes, boarding passes), **Hospitals & Medical Spaces** (patient privacy under Art. 21, ICUs, PRO approval), and **Courtrooms, Polling & Restricted Places** (court rules, secret ballots, lock-ups, high-security zones).
Refined **Railway Stations & Metro** with clear DRM/PRO permission and platform safety guidance.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All legal topic additions and updates were applied directly in `Source-Code/lib/data/photora_data.dart`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [90f03cb] - 2026-12-31 12:30:00 IST

- **Progression**: `db7b063` --> `2454f64` --> `90f03cb`
- **Old Commit Hash**: `db7b063`
- **New Commit Hash**: `90f03cb`
- **Timestamp (IST)**: `2026-12-31 12:30:00 IST`
- **Commit Message**: `feat(privacy): add interactive privacy checklist, consent card, and personal safety hub`

### Progression Summary
Created `PrivacyConsentSection` (`Source-Code/lib/widgets/privacy_consent_section.dart`) with glassmorphic styling.
Added an interactive **Pre-Post Privacy Checklist** (4 checkable items with live progress bar and `"Ready to Post"` badge).
Added a copyable bilingual **Quick Consent Request Card** (English & Hinglish) and 4 personal photography awareness cards covering close-up portraits, social sharing, family safety, and cybercrime reporting (`1930` / `cybercrime.gov.in`).
Integrated `PrivacyConsentSection` inside `ToolkitScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All privacy, consent, and personal photography awareness components were added inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [db7b063] - 2026-12-31 12:28:00 IST

- **Progression**: `b690edb` --> `4c3c99b` --> `db7b063`
- **Old Commit Hash**: `b690edb`
- **New Commit Hash**: `db7b063`
- **Timestamp (IST)**: `2026-12-31 12:28:00 IST`
- **Commit Message**: `feat(rights): add Know Your Rights section with simple legal awareness cards`

### Progression Summary
Created `KnowYourRightsSection` (`Source-Code/lib/widgets/know_your_rights_section.dart`) with 6 glassmorphic legal awareness cards covering public space freedom (Art. 19(1)(a)), privacy (Art. 21), staying calm when questioned, permits, restricted zones, and child safety.
Included a balanced **"If Asked to Delete a Photo"** guidance box explaining etiquette vs. lawful security directions.
Embedded `KnowYourRightsSection` inside `ToolkitScreen` and added a prominent **Know Your Rights** gradient quick-access banner on `HomeScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All Know Your Rights components and navigation updates were applied inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [b690edb] - 2026-12-31 12:26:00 IST

- **Progression**: `e1825f6` --> `5370347` --> `b690edb`
- **Old Commit Hash**: `e1825f6`
- **New Commit Hash**: `b690edb`
- **Timestamp (IST)**: `2026-12-31 12:26:00 IST`
- **Commit Message**: `feat(content): add easy plain-English explanations and examples for India photography rules`

### Progression Summary
Added `simpleSummary` ("In Simple Words") and `realLifeExample` fields to `LawTopic` for everyday, jargon-free clarity.
Authored friendly plain-English summaries and relatable Indian examples (Marine Drive, Taj Mahal, local bazaars, safaris, Digital Sky, Metro, etc.) for all 12 legal topics in `photora_data.dart`.
Updated `LawDetailSheet` with prominent **In Simple Words** and **Real-Life Example** callout cards, and added a quick **Easy Rule** banner plus simplified card previews in `LawsScreen`.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All content and UI updates were applied directly inside `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [e1825f6] - 2026-12-31 12:24:00 IST

- **Progression**: `6623995` --> `b6bb9bf` --> `e1825f6`
- **Old Commit Hash**: `6623995`
- **New Commit Hash**: `e1825f6`
- **Timestamp (IST)**: `2026-12-31 12:24:00 IST`
- **Commit Message**: `style(ui): apply purple, pink, blue, and orange gradients with glassmorphism`

### Progression Summary
Created `GlassSurface` (frosted `BackdropFilter` blur, translucent fill, crisp luminous borders) and `PhotoraAmbientBackground` (ambient purple, pink, blue, and orange radial glow mesh) in `Source-Code/lib/widgets/glass_surface.dart`.
Updated `PhotoraColors` and Material 3 light/dark themes in `app_theme.dart` with electric purple, neon pink, ocean blue, and sunset orange gradient tokens and translucent card/navigation bar styling.
Wrapped the main 5-tab `Scaffold` in `PhotoraAmbientBackground` with a floating frosted glass `NavigationBar`, enhanced `GradientCard` borders and dual-tone glow shadows, and adjusted bottom scroll padding across all tabs.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All glassmorphism widgets and theme tokens were updated directly in `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [6623995] - 2026-12-31 12:22:00 IST

- **Progression**: `c6a33a9` --> `3e741eb` --> `4faa307` --> `d0fe252` --> `6623995`
- **Old Commit Hash**: `d0fe252`
- **New Commit Hash**: `6623995`
- **Timestamp (IST)**: `2026-12-31 12:22:00 IST`
- **Commit Message**: `feat(home): build modern dashboard with search, categories, tips, quiz, and profile`

### Progression Summary
Upgraded `HomeScreen` into a modern dashboard featuring an inline live **Search** bar that filters Indian photography laws directly with instant result cards.
Added a colourful horizontal **Browse Categories** carousel (8 categories) wired directly to filter `LawsScreen` via `initialCategoryFilter`.
Built a dedicated **Quiz Challenge** banner with high-score progress bar, a horizontal **Field Tips** carousel, a rotating **Law Byte** spotlight, and an interactive **Profile** avatar + bottom sheet with stats, theme toggle, and Sign Out.

### Keylogger Report
Active session log files in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All dashboard enhancements were applied to `home_screen.dart`, `laws_screen.dart`, and `app.dart`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [c6a33a9] - 2026-12-31 11:44:00 IST

- **Progression**: `a8f0ba6` --> `4eb5aae` --> `c6a33a9`
- **Old Commit Hash**: `a8f0ba6`
- **New Commit Hash**: `c6a33a9`
- **Timestamp (IST)**: `2026-12-31 11:44:00 IST`
- **Commit Message**: `feat(auth): add login, signup, and guest login pages with offline session`

### Progression Summary
Added vibrant, cohesive **Login**, **Sign Up**, and **Guest Login** screens under `Source-Code/lib/screens/auth/` sharing a colourful `AuthBackdrop` gradient wrapper.
Implemented offline-first `UserSession` and `LocalAccount` models in `StorageService` using `SharedPreferences` for account registration, login validation, remember-me persistence, and guest mode.
Wired the auth flow into `PhotoraApp` (`SplashScreen` → `Login / Signup / Guest` → Main App Shell), personalized the `HomeScreen` greeting, and added a profile/sign-out card in `ToolkitScreen`.
Updated `test/widget_test.dart` to verify the full Splash → Login → Guest → 5-tab navigation flow.

### Keylogger Report
The active session keylogger log in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All authentication screens, models, storage methods, and tests were implemented inside `Source-Code/`.
Flutter SDK is not installed in this environment, so `flutter analyze` and `flutter test` were not run locally.

---

## [a8f0ba6] - 2026-12-31 11:42:00 IST

- **Progression**: `84ebc4b` --> `2ba9987` --> `a8f0ba6`
- **Old Commit Hash**: `84ebc4b`
- **New Commit Hash**: `a8f0ba6`
- **Timestamp (IST)**: `2026-12-31 11:42:00 IST`
- **Commit Message**: `feat(ui): add animated gradient splash screen with camera logo`

### Progression Summary
Created `SplashScreen` with a smoothly shifting India-inspired gradient background, pulsing bokeh orbs, and four floating Polaroid-style animated photography cards (`Heritage`, `Streets`, `Nature`, `Aerial`).
Added a custom `CustomPainter` camera logo with rotating teal aperture blades, elastic entrance animation, pulsing concentric rings, and a subtle shutter-flash pulse.
Wired `SplashScreen` into `PhotoraApp` with a smooth `AnimatedSwitcher` fade transition, animated loading progress bar, and a `Skip` button for instant navigation.
Updated `test/widget_test.dart` to verify the splash screen renders and transitions cleanly to the five navigation tabs when skipped.

### Keylogger Report
The active session keylogger log in `setup/keylogger/Windows/logs/` remained excluded from Git commits.
All splash screen code, custom vector painting, and transitions were implemented directly in `Source-Code/lib/`.
Flutter SDK is not installed in this environment, so widget tests and analyzer checks were not run locally.

---

## [84ebc4b] - 2026-12-31 11:41:00 IST

- **Progression**: `9942621` --> `84ebc4b`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `84ebc4b`
- **Timestamp (IST)**: `2026-12-31 11:41:00 IST`
- **Commit Message**: `feat(photora): build colourful public photography legal awareness app for India`

### Progression Summary
Replaced the starter RainWater template with **Photora**, a colourful Material 3 Flutter app for public photography legal awareness in India.
Added 12 curated Indian legal topics, an interactive "Can I Shoot Here?" scenario checker, a 10-question quiz, 8 myth-vs-fact cards, and a field toolkit with polite bilingual scripts and emergency helplines.
Implemented offline-first persistence via `SharedPreferences` for bookmarks, saved scenario checks, quiz high score, and light/dark theme preference.
Updated app branding in `pubspec.yaml`, Android manifest, web metadata, `test/widget_test.dart`, and `README.md`, and removed the four unused starter screens.

### Keylogger Report
An active session log file (`setup/keylogger/Windows/logs/2026-12-31__11-30-40.log`) was detected as untracked and excluded from Git commits.
All code generation and file updates for Photora were applied directly inside `Source-Code/` and documented in `README.md`.
Flutter SDK is not installed in this environment, so `flutter analyze`, `flutter test`, and APK builds were not run locally.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
