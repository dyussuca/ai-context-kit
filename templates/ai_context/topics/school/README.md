---
entity: TOPIC_SCHOOL
updated_at: 2026-01-01
version: 1.0.0
---
# School & Study Topic (`#学校関係`)

Store course lists, exam dates, assignment deadlines, and study notes here (or split into sub-files under `topics/school/` and link from `index.md`).

## Recommended Sub-Files (Create as Needed)
- `courses.md`: Timetable, room numbers, instructors, grading criteria
- `deadlines.md`: Upcoming reports, quizzes, exam dates

## Optional Windows Extension: Classic Outlook Mail Reader
If your university email is configured in **Classic Outlook** on your Windows PC, your AI agent can read recent emails directly via COM without IMAP/OAuth setup:
- Script bundled in `ai-context-kit`: `extras/optional_outlook_emails.ps1` (copy it to `ai_context/scripts/` if you use it)
- Usage: `powershell -ExecutionPolicy Bypass -File optional_outlook_emails.ps1 -Count 10`
- Use case: Ask "最近の大学メールを確認して" and the agent summarizes notices, room changes, and deadlines automatically.
- *(Note: Works with Classic Outlook desktop app only; the WebView-based "New Outlook" does not expose the COM API.)*
