# AI Usage Documentation - Notice 101 Flutter Assessment

This document outlines how artificial intelligence tools (such as Claude / LLM assistants within Android Studio) were utilized during the development of the **Notice 101** Flutter interview assessment project.

---

## 1. Summary of AI Assistance

AI tools served as a collaborative pair programming partner throughout the development lifecycle, assisting with:
- **Architectural Scaffolding:** Designing a clean, feature-based modular structure adhering to Clean Architecture principles.
- **Riverpod 3.x & Code Generation:** Structuring `@riverpod` annotations, `Notifier` / `AsyncNotifier` state classes, and generating `freezed` models and provider bindings (`.g.dart` & `.freezed.dart`).
- **Optimistic UI & Rollback Logic:** Crafting robust state mutation patterns in `NoticesController` ensuring instant user feedback with safe rollback mechanisms on simulated network failures.
- **Mock API & Interceptor Architecture:** Implementing `MockNoticeInterceptor` and `MockApiDebugController` to simulate network latencies, empty responses, and load/save failures.
- **Localization Integration:** Setting up `easy_localization` JSON assets for English (`en.json`) and Bangla (`bn.json`).
- **Testing Strategy:** Writing unit tests for `NoticeRepositoryImpl`, widget tests for `NoticesController`, and widget/UI tests for `NoticesScreen`.

---

## 2. Key Areas of AI Collaboration

### A. State Management & Optimistic Updates
- **Challenge:** Ensuring notices update their read status instantly in the UI when tapped or expanded, while handling asynchronous server confirmation and error rollback if the network request fails.
- **AI Contribution:** Provided the pattern for maintaining `pendingSaveIds`, `failedSaveIds`, and `previousNoticeStates` inside `NoticesUiState`, enabling targeted rollbacks and retry mechanisms without disrupting other items in the list.

### B. Mock API Interceptor Design
- **Challenge:** Creating a realistic backend simulation using Dio interceptors that reads from `assets/data/notices.json`, supports filters (`?filter=unread`), and dynamically responds to debug controls (delay toggles, fail-once switches, empty responses).
- **AI Contribution:** Designed `MockNoticeInterceptor` to parse query parameters, manipulate in-memory notice lists, and inject latency based on `MockApiDebugController`.

### C. Comprehensive Unit & Widget Testing
- **Challenge:** Achieving robust test coverage across data repositories, controllers, and screens.
- **AI Contribution:** Generated test scaffolding using `ProviderContainer`, mock `Dio`, and mock `SharedPreferences` (via `SharedPreferences.setMockInitialValues({})`), ensuring all 22 tests pass cleanly.

---

## 3. Verification & Quality Assurance

Every piece of AI-suggested code was rigorously reviewed, compiled, statically analyzed (`flutter analyze`), and verified via automated test suites (`flutter test`) to ensure adherence to idiomatic Dart/Flutter best practices and project requirements.
