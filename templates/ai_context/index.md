---
entity: CONTEXT_INDEX
updated_at: 2026-12-10
version: 2.0.0
---
# AI Context Central Hub (Modular v2 / Drive-First)

> **Architecture principle**: Keep startup context compact (`index.md`, `core/`, `memories/active_summary.md`, `memories/pending_tasks.md`). Load `topics/<topic>/*.md` strictly on demand. Store all reusable knowledge on Google Drive so every AI session and device shares one source of truth.

## 1. Core System (Always Loaded at Session Start)
- [User Profile](core/user_profile.md): User preferences, environment, devices
- [Response Rules](core/response_rules.md): Persistence, formatting, safety guards, add-on rules
- [Persona](core/persona.md): Conversation tone (direct interaction only; dropped in agent/script mode)
- [Antigravity Common Rules](agents/antigravity/common.md): Device-neutral rules
- [Antigravity Windows Entry](agents/antigravity/GEMINI.windows.md): Windows paths & Drive-First notes

## 2. Working Memories
- [Active Summary](memories/active_summary.md): Current state + pointers only (keep compact)
- [Pending Tasks](memories/pending_tasks.md): Open handoff checklist
- `memories/archives/`: Archived monthly logs and completed task snapshots

## 3. Specialized Topics (Load on Demand)
- **School & Study**:
  - [School Hub](topics/school/README.md): Courses, assignments, study notes

## 4. Installed Add-ons
<!-- ADDONS: each add-on installer appends exactly one line below this marker (skip if its line already exists) -->

## 5. Verification
- `scripts/verify.py`: Deterministic checker for frontmatter, broken links, and Python syntax (`python scripts/verify.py`).
