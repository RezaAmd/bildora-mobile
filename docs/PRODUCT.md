# Product Definition — Bildora Mobile

## 1. Product overview
Bildora helps people manage construction and renovation projects. The mobile app is intended to make important project information and everyday project operations accessible from the user's phone.

The product is designed primarily for the Iranian market. The main interface language is Persian.

## 2. Problem
Construction and renovation information is often scattered across messaging apps, paper notes, spreadsheets, receipts, and personal memory. This makes it difficult to:
- Remember upcoming work and payment dates.
- Track expenses and keep receipts.
- Understand what has been purchased and what is still needed.
- Follow project tasks and outstanding work.
- Keep project information organized and accessible.

These are product hypotheses based on early user conversations and must be validated with more users.

## 3. Target users
Initial user groups:
- A person who owns land or a property and wants to manage its construction or renovation.
- A contractor or project operator who coordinates work, purchases, and payments.
- A project owner who wants visibility into project status and spending.

Do not assume all users have construction-management expertise.

## 4. Product principles
1. Project-first: users select or create a project before working with its information.
2. Practical over complex: prioritize everyday tasks over enterprise workflows.
3. Fast capture: recording an expense, task, or purchase should require as little effort as possible.
4. Information in one place: project records should be easier to find than scattered messages and paper notes.
5. Progressive detail: allow a simple record first and optional details when needed.
6. Honest status: show known facts and dates; do not imply precision that the data does not support.

## 5. Product experience
The app should help users answer:
- What is happening in this project?
- What needs to be done next?
- What has been spent?
- What has been purchased?
- Which payments or tasks are approaching?
- Where are the related documents and receipts?

## 6. Mobile product direction
The initial mobile experience should prioritize frequent, field-friendly operations and project visibility. The exact boundary between mobile-only, web-only, and shared capabilities remains a product decision; do not assume that every future web capability must be implemented in the first mobile release.

## 7. Business and domain assumptions
- A project is created by a user.
- The creator and the project owner are not necessarily the same person.
- A project can have multiple owners.
- Owner information does not require each owner to have a user account in the MVP.
- A project can exist without a registered owner or contract; these details can be added later.
- A project may have no registered contractor contract yet. The UI should say that no contract has been registered, not infer that the project is personal.
- Documents such as contract scans and receipts belong to document storage and can be associated with relevant project records.

## 8. Out of scope unless explicitly approved
- Complex organization and company administration.
- Fine-grained role and permission systems.
- Mandatory multi-user collaboration workflows.
- Accounting-grade bookkeeping and tax features.
- AI-based quantity estimation or cost prediction.
- Automatic construction progress percentages without reliable source data.
