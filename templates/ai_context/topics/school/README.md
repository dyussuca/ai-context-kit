---
entity: TOPIC_SCHOOL
updated_at: 2026-12-10
version: 1.0.0
---
# School & Study Topic

Store course lists, exam dates and deadlines here (split into sub-files under `topics/school/` when it grows). The notes themselves live in the notes folder (`core/drive_layout.md`), named by `core/naming_conventions.md` §4; this topic keeps only facts and pointers.

## Recommended Sub-Files (Create as Needed)
- `courses.md`: Timetable, room numbers, instructors, grading criteria
- `deadlines.md`: Upcoming reports, quizzes, exam dates (open items also go to `memories/pending_tasks.md`)

## Optional Windows Extension: Classic Outlook Mail Reader
If your university email is configured in **Classic Outlook** on your Windows PC, your AI agent can read recent emails directly via COM without IMAP/OAuth setup:
- Script bundled in `ai-context-kit`: `extras/optional_outlook_emails.ps1` (copy it to `ai_context/scripts/` if you use it)
- Usage: `powershell -ExecutionPolicy Bypass -File optional_outlook_emails.ps1 -Count 10`
- Use case: Ask "最近の大学メールを確認して" and the agent summarizes notices, room changes, and deadlines automatically.
- *(Note: Works with Classic Outlook desktop app only; the WebView-based "New Outlook" does not expose the COM API.)*
