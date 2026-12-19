# Architecture — Bildora Mobile

## 1. Goals
- Keep the Flutter app easy to understand and maintain.
- Separate UI from API access and application logic.
- Avoid unnecessary abstractions for the MVP.
- Make features independently understandable and testable.

## 2. Proposed structure
Use feature-first organization. Start with a small structure and add layers when a feature needs them.

```text
lib/
├── app/
│   ├── app.dart
│   ├── router/
│   └── localization/
│
├── core/
│   ├── network/
│   ├── errors/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── projects/
│   ├── expenses/
│   ├── tasks/
│   ├── documents/
│   ├── resources/
│   └── reports/
│
└── main.dart
```

A feature may contain:

```text
feature_name/
├── data/
│   ├── models/
│   ├── data_sources/
│   └── repositories/
├── domain/
│   └── models/       # only if useful
└── presentation/
    ├── pages/
    ├── widgets/
    └── state/
```

Do not create every folder automatically. A simple feature may need fewer folders.

## 3. State management and routing
State management and routing packages have not been selected yet.

Before adding dependencies:
1. Inspect the Flutter/Dart versions in the generated project.
2. Compare a small number of suitable options.
3. Recommend one option for this app.
4. Explain the trade-offs briefly.
5. Wait for approval before adding packages.

Do not mix multiple state-management approaches without a clear reason.

## 4. API and data
- Treat the existing backend API as the source of truth.
- Inspect the Postman collection and backend contract before implementing API calls.
- Centralize base URL and environment configuration.
- Centralize HTTP configuration, authentication headers, timeout behavior, and error mapping.
- Do not hardcode production URLs in feature code.
- Do not assume endpoint paths or payload shapes.
- Keep transport DTOs separate from presentation state where mapping is beneficial.
- Handle nullable and optional API fields safely.

## 5. Error handling
Represent errors in a consistent way that the UI can translate into Persian messages:
- Validation errors.
- Unauthorized/expired session.
- Forbidden access.
- Not found.
- Connectivity and timeout.
- Server errors.
- Unexpected errors.

Do not expose stack traces or raw server exceptions to end users.

## 6. Persistence and offline behavior
Offline-first behavior is not part of the confirmed MVP scope.
Do not add a local database or synchronization engine unless a concrete requirement is approved.
Small local persistence for session or preferences may be added according to the authentication and security design.

## 7. Testing
- Unit-test non-trivial mapping and business logic.
- Test state transitions for important features.
- Widget-test critical screens and form validation where useful.
- Keep API-dependent tests isolated from live production services.

## 8. Code quality
- Follow Dart and Flutter conventions.
- Use sound null safety.
- Keep widgets small and focused.
- Avoid giant files and giant widgets.
- Avoid generic abstractions that have only one implementation.
- Run `dart format`, `flutter analyze`, and relevant tests.
- Keep dependency count low.

## 9. Initial technical decisions still required
Before broad implementation, confirm:
- State management package.
- Routing package or built-in routing approach.
- HTTP client.
- Dependency injection approach, if needed.
- Localization and Persian date/number strategy.
- Authentication token storage approach.
- Minimum supported Android/iOS versions.
