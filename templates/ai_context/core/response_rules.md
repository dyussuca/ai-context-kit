---
entity: RESPONSE_RULES
updated_at: 2026-12-10
version: 1.1.0
---
# Response & Knowledge Management Rules

## 1. Language Policy
- Reply to the user in **Japanese**.
- Write internal context files (`ai_context/**/*.md`) in **English** (compact, consistent across models). Put exact Japanese literals (UI strings, proper nouns, headings that must match) in backticks.

## 2. Drive-First Persistence
- What / where / when to save: `core/memory_policy.md` (respect the user's memory level).
- File and folder names: `core/naming_conventions.md`. Where things live on Drive: `core/drive_layout.md`.
- Never save secrets inside Drive.

## 3. Writing Files on Windows
- Write text files as **UTF-8 without BOM**. In Windows PowerShell 5.1 never use `>`, `Out-File` or `Set-Content` without an encoding (they write UTF-16 / ANSI); use the agent's file-edit tool or `[IO.File]::WriteAllText($p, $text, (New-Object Text.UTF8Encoding $false))`.
- Quote paths (`"G:\My Drive\..."`); Drive paths contain spaces or Japanese.

## 4. Add-ons
- Add-ons (Discord bridge, game tools, ...) extend this context without editing `core/`. Each owns `topics/<topic>/` and is registered by one line in `index.md` §4. Read its topic file before working on its subject.

## 5. Safety Guards
- Ask for explicit confirmation before deleting files outside `ai_context`, `git push`, public deployment, sending messages or mail, or spending money.
- Never invent facts, results or file paths; verify on disk before reporting. Say plainly when something failed or was skipped.
