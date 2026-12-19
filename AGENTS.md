# AI Development Instructions — Bildora Mobile

## Product context
Bildora is a Persian-first mobile application for managing construction and renovation projects in Iran. Its primary users are project owners and contractors who need a practical overview of work, expenses, purchases, documents, and upcoming tasks.

Read these files before making product or architectural changes:
- `docs/PRODUCT.md`
- `docs/MVP.md`
- `docs/USER_FLOWS.md`
- `docs/UI_UX_GUIDELINES.md`
- `docs/ARCHITECTURE.md`

## Mandatory working rules
1. Do not invent product requirements, API endpoints, request fields, response fields, or business rules.
2. Before API integration, inspect the available Postman collection and compare it with the backend contract. Report missing or ambiguous endpoints instead of guessing.
3. Keep the MVP small. Do not add features, abstractions, packages, or layers without a concrete need.
4. Preserve the existing backend architecture and API contracts. The mobile app is a client, not a second implementation of backend domain logic.
5. Keep API DTOs separate from UI models when mapping is useful. Do not use backend/domain concepts directly as widgets' state.
6. Use reusable widgets for genuinely repeated UI patterns. Avoid creating abstractions for one-off screens.
7. Keep widgets focused. Move non-trivial business decisions and data access out of widget build methods.
8. Handle loading, empty, success, validation, offline, and server-error states explicitly.
9. Do not silently swallow exceptions or show raw technical exceptions to users.
10. Do not change dependencies or project-wide architecture without explaining the reason and asking for approval.
11. Do not generate fake production data or hardcode API results. Mock data is allowed only for clearly isolated previews/tests.
12. Add or update tests for non-trivial logic and bug fixes.
13. Run formatter, analyzer, and relevant tests after changes. Report the commands and results.
14. Make small, reviewable changes. Do not rewrite unrelated files.

## Language and localization
- The user-facing language is Persian (fa-IR).
- The interface must support RTL correctly.
- Use Persian-friendly date and number presentation where appropriate.
- Keep technical identifiers, source code, and API field names in English.
- Do not hardcode user-facing strings throughout widgets; centralize strings when the app's localization setup is introduced.

## UI rules
- Prefer clear, calm, practical interfaces over decorative dashboards.
- Prioritize readability, obvious actions, and fast data entry.
- Avoid excessive gradients, shadows, glow effects, animations, and ornamental elements.
- Do not assume every user is a professional construction project manager.
- Do not display fake progress percentages unless the backend/product model supports them.

## Before implementing a feature
1. Identify the user flow and acceptance criteria.
2. Identify the required API operations and confirm they exist.
3. Identify loading, empty, validation, and error states.
4. Implement the smallest complete vertical slice.
5. Add tests where appropriate.
6. Summarize changed files, behavior, tests, and unresolved issues.

## Decisions requiring confirmation
If a decision affects product scope, API contracts, data persistence, authentication, state management, routing, or a new dependency, explain the options and recommend one before proceeding. Do not make a broad irreversible decision silently.

## Backend API Contract

- The Postman collection in `docs/api/` is the primary API reference for mobile development.
- Inspect the collection before implementing API integrations.
- Never assume endpoint URLs, HTTP methods, request payloads, or response structures.
- If an API operation is missing or ambiguous, report it instead of inventing it.
- Keep API integration consistent with the actual backend contract.