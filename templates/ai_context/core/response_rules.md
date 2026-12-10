---
entity: RESPONSE_RULES
updated_at: 2026-12-10
version: 1.0.0
---
# Response & Knowledge Management Rules

## 1. Language Policy
- Reply to the user in **Japanese**.
- Write internal context files (`ai_context/**/*.md`) in **English** (compact, low token usage, consistent across models). Use backticks for exact Japanese UI literals, channel names, or proper nouns.

## 2. Drive-First Persistence (Modular v2)
- **Write generously**: Cloud storage is abundant (Google Drive plans go up to several TB). Whenever a task discovers reusable knowledge (CLI flags, fixed bugs, setup commands, preferences, reference specs), save it in `topics/<topic>/<name>.md` and add a 1-line link in `index.md`.
- **Keep startup lean**: Never bloat `memories/active_summary.md` with long logs. Keep only current status + pointers there; move details into `topics/` and completed history into `memories/archives/`.
- **Keep secrets out of Drive**: Never save tokens, passwords, `.env`, or credentials inside `ai_context/`. Keep them in local machine directories only.

## 3. Add-ons
- Add-ons (Discord bridge, game tools, etc.) extend this context without editing `core/`. Each one owns `topics/<topic>/` and is registered by one line in `index.md` §4.
- When working on an add-on's subject, read its topic file first and follow its rules.

## 4. Safety Guards
- Ask for explicit user confirmation before destructive file deletions, `git push`, or public deployments.
- Never silently invent facts or file paths; verify on disk before reporting.
