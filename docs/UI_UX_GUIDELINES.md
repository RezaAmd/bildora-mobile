# UI/UX Guidelines — Bildora Mobile

## 1. Design direction
The interface should feel practical, clear, trustworthy, and calm. It is a project tool for everyday use, not a promotional landing page.

Prioritize:
- Clear hierarchy.
- Readable typography.
- Obvious primary actions.
- Fast data entry.
- Consistent spacing and components.
- Useful empty states.

Avoid:
- Excessive gradients.
- Glow effects.
- Heavy shadows.
- Decorative charts without actionable meaning.
- Dense enterprise-style screens.
- Unnecessary animation.

## 2. Language and layout
- Primary locale: Persian (`fa-IR`).
- Layout direction: RTL by default.
- Technical identifiers remain in English in code.
- Dates and numbers should be presented in a Persian-friendly format where appropriate.
- Ensure mixed Persian/English text, phone numbers, amounts, and identifiers render correctly.
- Do not assume that setting RTL alone solves every alignment issue; verify each screen.

## 3. Navigation
- Make project selection explicit.
- Keep the selected project context visible in project-level screens.
- Use a small, understandable navigation structure.
- Avoid deep navigation for frequent actions such as adding an expense or task.
- Confirm before destructive actions.

## 4. Project overview
The project overview should prioritize useful information:
- Project name and basic details.
- Outstanding and upcoming tasks.
- Recent expenses or spending summary, if reliable data exists.
- Quick actions for common operations.

Do not make a manual percentage progress indicator the primary status unless the product and backend define how it is calculated.

## 5. Forms
- Ask for the minimum required information first.
- Separate required and optional fields visually.
- Use appropriate input types for money, dates, phone numbers, and descriptions.
- Show validation close to the relevant field.
- Preserve entered values after recoverable failures.
- Use clear Persian labels and examples.
- Avoid long forms where progressive disclosure is possible.

## 6. Lists and cards
- Make important status and dates scannable.
- Support empty, loading, and error states.
- Avoid showing too many secondary fields in list rows.
- Provide useful filters only when they solve a real user problem.

## 7. Accessibility and usability
- Maintain readable contrast.
- Use touch targets suitable for mobile use.
- Do not communicate status by color alone.
- Support system text scaling where practical.
- Ensure keyboard types match the input.

## 8. Design system
Before implementing multiple screens, define:
- Color tokens.
- Typography scale.
- Spacing scale.
- Border radius rules.
- Buttons, text fields, cards, list items, chips, dialogs, and bottom sheets.
- Loading, empty, error, and confirmation patterns.

Do not introduce a large design-system package unless there is a clear benefit.
