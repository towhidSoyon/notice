# Notice 101 — Flutter Interview Assessment

A production-grade, offline-first Flutter application built for the **Notice 101** interview assessment. The application manages academic and administrative notices with robust local persistence, optimistic UI updates, multi-language support (English & Bangla), and an interactive debug control panel.

---

## 1. Project Overview

Notice 101 is designed to demonstrate professional Flutter development standards, adhering to Clean Architecture principles, reactive state management with Riverpod, type-safe data serialization with Freezed, and comprehensive test coverage. It provides students and faculty with a seamless feed of notices, instant read-status tracking, category filtering, and resilience against unstable network conditions.

---

## 2. Features

- **Notice Feed & Unread Badge:** Displays a real-time count badge of unread notices with an instant toggle for unread-only filtering.
- **Category Filtering:** Filter notices across categories (All, Exams, Classes, General) using interactive filter chips.
- **Expandable Notice Cards:** Tapping a notice expands its detailed description and automatically marks it as read.
- **Mark All as Read:** Global action to mark all unread notices as read in a single tap with optimistic updates.
- **Pull-to-Refresh:** Refreshes the notice feed while preserving ongoing local state modifications.
- **Bilingual Localization:** Fully localized in English (en) and Bangla (bn) using Easy Localization.
- **Interactive Debug Control Panel:** Floating debug sheet allowing testers to simulate server errors (load/save failures), toggle empty states, and switch network delays (500ms vs 5s).

---

## 3. Screenshots & Visual Walkthrough

Below is the complete visual walkthrough of the application across different states, filters, and debug configurations, referencing all captured screenshots:

| Notice Feed (Home) | Expanded Notice Card |
| :-----------------: | :------------------: |
| ![Notice Feed](screenshots/Screenshot_20261209_142137.png) | ![Expanded Notice](screenshots/Screenshot_20261209_142151.png) |
| *Main dashboard showing all notices with unread indicator badges.* | *Expanded notice view showing body content and automatic read update.* |

| Unread Notices Filter | Debug Control Panel |
| :-------------------: | :-----------------: |
| ![Unread Filter](screenshots/Screenshot_20261209_142157.png) | ![Debug Panel](screenshots/Screenshot_20261209_142206.png) |
| *Filtered view showing only unread notices.* | *Interactive mock API debug sheet for latency & failure injection.* |

| Category Filtering | Detailed Notice Inspection |
| :----------------: | :------------------------: |
| ![Category Filter](screenshots/Screenshot_20261209_142214.png) | ![Detailed Inspection](screenshots/Screenshot_20261209_142224.png) |
| *Filtering notices by specific academic categories.* | *Inspecting notice metadata, timestamps, and priority badges.* |

| Error Simulation / Rollback | Final State / Refreshed Feed |
| :-------------------------: | :--------------------------: |
| ![Error State](screenshots/Screenshot_20261209_142237.png) | ![Final State](screenshots/Screenshot_20261209_142251.png) |
| *Simulated server save failure with optimistic rollback and retry action.* | *Successfully synchronized feed after state resolution.* |

---

## 4. Technology Stack

- **Framework:** Flutter (v3.44.4)
- **Language:** Dart (v3.12.2)
- **State Management:** Flutter Riverpod (`^3.5.0`) & Riverpod Annotation (`^4.0.8`)
- **Routing:** GoRouter (`^18.2.0`)
- **Networking:** Dio (`^5.11.1`) with custom Mock Interceptor
- **Data Modeling & Serialization:** Freezed (`^3.1.0`) & JSON Serializable (`^4.12.0`)
- **Localization:** Easy Localization (`^3.0.8`) & Intl (`^0.20.2`)
- **Local Persistence:** SharedPreferences (`^2.5.6`)

---

## 5. Architecture

The project follows a **Feature-based Clean Architecture** pattern, ensuring strict separation of concerns across three layers within the `notices` feature:

1. **Domain Layer (`domain/`)**: Contains business logic entities (`Notice`), repository contracts (`NoticeRepository`), and domain-specific exceptions (`NoticeException`, `NetworkException`, etc.). This layer is completely independent of external frameworks.
2. **Data Layer (`data/`)**: Implements repository interfaces (`NoticeRepositoryImpl`), handles API communication via Dio (`MockNoticeInterceptor`), manages mock debug states (`MockApiDebugController`), and handles local persistence via SharedPreferences (`notice_datasource_providers.dart`).
3. **Presentation Layer (`presentation/`)**: Manages UI state (`NoticesUiState`, `NoticesController`, `NoticesNotifier`) and renders screens and widgets (`NoticesScreen`, `NoticeCard`, `DebugPanelSheet`).

---

## 6. Project Structure

```text
lib/
├── app.dart                               # Root app widget & theme wiring
├── core/
│   ├── localization/                      # Locale constants & helpers
│   ├── router/                            # GoRouter configuration
│   └── storage/                           # SharedPreferences provider
└── features/
    └── notices/
        ├── data/
        │   ├── datasources/               # Mock interceptor & debug controller
        │   ├── models/                    # NoticeModel (Freezed + JSON)
        │   └── repositories/              # NoticeRepositoryImpl
        ├── domain/
        │   ├── entities/                  # Notice domain entity
        │   ├── exceptions/                # Custom exceptions
        │   └── repositories/              # NoticeRepository interface
        └── presentation/
            ├── providers/                 # Riverpod controllers & notifiers
            ├── screens/                   # NoticesScreen
            ├── state/                     # NoticesUiState (Freezed)
            └── widgets/                   # NoticeCard, DebugPanelSheet, FilterChips, etc.
assets/
├── data/
│   └── notices.json                       # Mock notice dataset
└── translations/
    ├── bn.json                            # Bangla translations
    └── en.json                            # English translations
test/
└── features/
    └── notices/
        ├── data/
        │   └── notice_repository_impl_test.dart
        └── presentation/
            ├── notices_controller_test.dart
            └── notices_screen_test.dart
screenshots/
├── Screenshot_20261209_142137.png         # Notice Feed (Home)
├── Screenshot_20261209_142151.png         # Expanded Notice Card
├── Screenshot_20261209_142157.png         # Unread Notices Filter
├── Screenshot_20261209_142206.png         # Debug Control Panel
├── Screenshot_20261209_142214.png         # Category Filtering
├── Screenshot_20261209_142224.png         # Detailed Notice Inspection
├── Screenshot_20261209_142237.png         # Error Simulation / Rollback
└── Screenshot_20261209_142251.png         # Final State / Refreshed Feed
```

---

## 7. Installation and Setup

### Prerequisites
- Flutter SDK `^3.12.2` (tested on Flutter 3.44.4)
- Dart SDK `^3.12.2`
- Android Studio / VS Code with Flutter & Dart plugins

### Step 1: Clone the Repository
```bash
git clone <repository-url>
cd Notices
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

---

## 8. How to Run

To run the app on a connected emulator or physical device:
```bash
flutter run
```

---

## 9. Code Generation

The project utilizes `build_runner` with `riverpod_generator` and `freezed` for code generation. If you modify any annotated models or controllers, regenerate the code using:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 10. Running Tests

The test suite includes unit tests for repositories, controllers, and widget tests for screens. Run all tests with:

```bash
flutter test
```

> **Test Results:** All 22 tests pass successfully with zero failures.

---

## 11. Mock API and Debug Controls

To test error handling, latency, and empty states without a real backend server, the app includes a robust mock framework:
- **`MockNoticeInterceptor`**: Intercepts Dio HTTP requests (`GET /notices`, `POST /notices/{id}/read`, `POST /notices/read-all`), returning mock data from `assets/data/notices.json`.
- **`MockApiDebugController`**: Controlled via the floating debug button in the app bar (`DebugPanelSheet`), allowing testers to:
  - Simulate server errors on the next load (`failNextLoadOnce`).
  - Simulate save errors on the next mark-as-read action (`failNextSaveOnce`).
  - Return an empty notice list (`simulateEmptyResponse`).
  - Toggle network latency between **Normal (500ms)** and **Slow (5s)**.

---

## 12. Key Technical Decisions

- **Repository Pattern:** Decouples data fetching (Dio API / SharedPreferences) from presentation logic, making it straightforward to swap implementations or test in isolation.
- **Optimistic Mark-as-Read:** When a user taps or expands a notice, the UI updates instantly (`isRead: true`), enhancing perceived performance before the network request completes.
- **Rollback on Save Failure:** If a network request fails, the repository/controller reverts the notice's read state to its previous state (`previousNoticeStates`), adds the ID to `failedSaveIds`, and presents a snackbar with a retry option.
- **Retry Behavior:** Users can tap "Retry" on failed notices (`retryMarkAsRead`), which clears error flags and re-attempts the network mutation.
- **Local Read-State Persistence:** Read statuses are serialized and stored locally via `SharedPreferences`. When fetching notices from the mock API, local read statuses are merged so user progress persists across app restarts.
- **Bilingual Localization:** Fully integrated with `easy_localization` supporting dynamic runtime language switching between English (`en`) and Bangla (`bn`).
- **Loading, Empty & Error States:** 
  - **Loading:** Skeleton placeholder cards (`SkeletonNoticeCard`) render during initial fetches.
  - **Empty:** Dedicated empty view (`EmptyNoticeView`) handles zero-result filters or empty server payloads.
  - **Error:** Error view (`ErrorNoticeView`) catches network or server failures with a retry button.

---

## 13. What Was Cut

To stay within realistic assessment scope, the following optional enhancements were omitted:
- **Push Notifications (FCM / Local Notifications):** Simulated via in-app banner alerts rather than background push notifications.
- **Offline Mutation Queue (SQLite / Isar):** Read statuses persist locally via `SharedPreferences`, but complex multi-action offline queue synchronization (e.g., syncing batched offline actions upon reconnect) was not implemented.
- **Rich Text / Attachment Preview:** Notices display plain/markdown text descriptions without embedded document/image attachment viewers.
- **Biometric Authentication:** FaceID/Fingerprint lock on startup was excluded.

---

## 14. What I Would Improve With More Time

Given additional development time, the following enhancements would be prioritized:
1. **Automated Integration Testing:** Add end-to-end integration tests (`integration_test`) simulating full user journeys (launch -> filter -> expand -> offline failure -> retry).
2. **Advanced Offline Synchronization:** Implement a robust SQLite/Isar-backed offline queue to queue mutations when offline and flush them upon network restoration.
3. **Accessibility (a11y):** Conduct a thorough audit of semantic labels, touch target sizes, and screen reader announcements across all states.
4. **Backend Replacement:** Configure flavor-based endpoints to seamlessly switch between the mock Dio interceptor and a production REST/GraphQL backend.

---

## 15. AI Usage

For a detailed breakdown of how artificial intelligence tools were utilized during the design, implementation, and testing phases of this project, please refer to [AI_USAGE.md](AI_USAGE.md).
