# User Flows — Bildora Mobile

These flows describe the intended user experience. They do not define API endpoints; API operations must be verified separately.

## 1. Launch and session
1. User opens the app.
2. App checks the existing session.
3. If authenticated, navigate to the project list or the last selected project if that behavior is supported.
4. If not authenticated, show the sign-in flow.
5. If the session is expired, explain the situation and request sign-in again.

## 2. Select a project
1. User sees the projects they can access.
2. Each project card shows a useful identity, such as project name, location, and status when available.
3. User selects a project.
4. App opens the project overview.
5. User can switch projects without losing unsaved form data silently.

## 3. Create a project
1. User starts project creation.
2. App asks only for fields required by the backend and essential to identify the project.
3. User submits the form.
4. App shows validation errors beside the relevant fields.
5. On success, app opens the created project.
6. Owners and contracts may be added later; they are not prerequisites for project creation.

## 4. Project overview
The overview should make the following easy to find:
- Project identity and status.
- Upcoming or outstanding tasks.
- Recent expenses or spending summary, if available.
- Relevant quick actions.
- Links to owners, contracts, documents, resources, and reports when implemented.

Do not fill unavailable sections with invented numbers.

## 5. Register an expense
1. User opens Expenses.
2. User taps Add Expense.
3. User enters the required amount, date, and category or other fields required by the API.
4. User may add a description and optional details.
5. User may attach a receipt if supported.
6. User submits.
7. App confirms success and refreshes the expense list and relevant summary.

The form should support quick entry. Optional details should not overwhelm the initial screen.

## 6. Create or update a task
1. User opens Tasks.
2. User views open, completed, or overdue tasks when those states are available.
3. User creates or opens a task.
4. User enters title and any required details.
5. User sets a due date if supported.
6. User saves the task.
7. App updates the list and status.

## 7. Add a project owner
1. User opens Project Owners.
2. User adds an owner's name and phone number, based on the backend contract.
3. User saves.
4. App refreshes the owner list.

## 8. Register a project contract
1. User opens Project Contract.
2. If no contract exists, app clearly shows that no contract has been registered.
3. User enters the available contract details.
4. User saves the contract.
5. User can later edit it or access linked documents if supported.

## 9. General error behavior
- Preserve form input when a request fails, where practical.
- Distinguish validation errors, connectivity errors, authentication errors, and server errors.
- Provide a retry action when retrying is safe.
- Avoid duplicate submissions for create operations.
