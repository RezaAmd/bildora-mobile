# MVP Scope — Bildora Mobile

## 1. Goal
Deliver a useful first mobile version that lets a user access a project and manage the most important day-to-day information without recreating an enterprise construction platform.

## 2. MVP capability areas

### A. Authentication and user session
- Sign in and maintain an authenticated session according to the existing backend API.
- Handle expired sessions and sign-out.
- Do not invent an authentication flow or token strategy; verify the backend contract first.

### B. Projects
- View the user's projects.
- Select a project.
- View project information.
- Create a project if the backend supports it.
- Edit project information if supported.
- A project can be created without owners or a contract.

### C. Project owners
- View registered owners.
- Add, edit, and remove owners if supported by the API.
- Owner records are not necessarily application users.

### D. Project contracts
- View contract information and its registered status.
- Create or update the main project contract if supported by the API.
- Contract registration is optional and can happen after project creation.
- Display attached contract documents only when supported by the document API.

### E. Tasks and planning
- View project tasks.
- Create and update tasks.
- Show due dates and completion status when available from the API.
- Do not invent recurring-task behavior if the API does not support it.

### F. Expenses and payments
- View project expenses.
- Register an expense with the minimum required information.
- Support optional expense details if the API provides them.
- Keep expenses distinct from payments. An expense records a cost; a payment records money paid.
- Do not require invoice or receipt attachment unless the backend explicitly requires it.
- Show payment due dates only when represented by backend data.

### G. Documents
- View project documents.
- Upload or attach documents only if the API supports the operation.
- Support receipts, contracts, and other project files according to backend capabilities.

### H. Resources and purchases
- Show required or acquired materials when those API capabilities are available.
- Do not implement quantity estimation in the first release unless explicitly approved.

### I. Reports and overview
- Show a concise project overview using available API data.
- Prefer totals, dates, counts, and recent activity that can be derived reliably.
- Do not fabricate progress percentages or financial summaries from incomplete data.

## 3. Suggested implementation priority
1. App shell, localization, RTL, navigation.
2. Authentication/session, based on confirmed API contract.
3. Project list, project selection, project details.
4. Expense list and expense creation.
5. Task list and task creation/update.
6. Owners and contract information.
7. Documents.
8. Resources and reports, depending on backend readiness.

This is a suggested order, not permission to invent missing backend endpoints.

## 4. Acceptance criteria for every feature
A feature is not complete until:
- The main success path works.
- Loading state is implemented.
- Empty state is implemented.
- Validation errors are understandable in Persian.
- Network and server errors are handled.
- The screen works in RTL.
- The API contract is respected.
- Relevant tests pass.

## 5. Explicit exclusions for the first release
Unless approved later:
- Offline-first synchronization.
- Complex permissions and organization membership.
- Chat or messaging.
- AI construction estimates.
- Advanced scheduling and Gantt charts.
- Accounting and tax workflows.
- Full web-app feature parity.
