---
entity: CONTEXT_INDEX
updated_at: 2026-12-10
version: 2.1.0
---
# AI Context Central Hub (Modular v2 / Drive-First)

> Startup context is small and loaded by `GEMINI.md`. Everything else is read on demand from this map. One fact lives in one place; this file only links.

## 1. Core (always loaded: profile, rules, persona, active summary)
- [User Profile](core/user_profile.md): who the user is, devices, Drive root, memory level, preferences
- [Response Rules](core/response_rules.md): language, persistence, Windows file writing, safety guards
- [Persona](core/persona.md): conversation tone (direct interaction only)
- [Memory Policy](core/memory_policy.md): what to save, where, when; memory levels (read before saving)
- [Naming Conventions](core/naming_conventions.md): file/folder/date patterns (read before creating files)
- [Drive Layout](core/drive_layout.md): top-level Drive folders, projects, what stays off Drive
- [Antigravity Common Rules](agents/antigravity/common.md) / [Windows Entry](agents/antigravity/GEMINI.windows.md)

## 2. Working Memories
- [Active Summary](memories/active_summary.md): current state + pointers only
- [Pending Tasks](memories/pending_tasks.md): open tasks with due dates
- `memories/archives/`: finished tasks and old logs (`YYYY-MM.md`)

## 3. Topics (load on demand; one line per topic or project)
- [School](topics/school/README.md): courses, deadlines, study notes

## 4. Installed Add-ons
<!-- ADDONS: each add-on installer appends exactly one line below this marker (skip if its line already exists) -->

## 5. Verification
- `scripts/verify.py`: names, encoding, frontmatter, links, orphan topics, placeholders, summary size, secrets, Python syntax (`python scripts/verify.py`).
