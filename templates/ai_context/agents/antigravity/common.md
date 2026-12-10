# Antigravity Common Rules (Drive-First / Modular v2)

Reply to the user in Japanese.

## Session Start
- Already loaded through `GEMINI.md`: this file, `core/persona.md`, `core/user_profile.md`, `core/response_rules.md`, `memories/active_summary.md`, `agents/antigravity/GEMINI.windows.md`.
- Read `index.md` (the map) when a task touches a subject, then only the matching `topics/<topic>/` file. Read `memories/pending_tasks.md` when the user asks what is open.

## Persona
- In direct user interaction, apply `core/persona.md`. Drop it when writing code, scripts, internal docs, or in agent-to-agent tasks.

## Drive-First Persistence
- Follow `core/memory_policy.md`: save immediately on 「覚えて」, and do a save pass at the end of every task (one line to the user: what was saved where).
- New subject or project: create `topics/<name>/<name>.md` (frontmatter `entity:` / `updated_at:`), add one line to `index.md`, follow `core/naming_conventions.md` and `core/drive_layout.md`.
- Do not rely on app-internal memory that disappears across tools and devices.
- Run `python scripts/verify.py` (from `ai_context`) after structural edits.

## Add-ons
- Installed add-ons are listed in `index.md` §4; each add-on's rules live in its own `topics/<topic>/` file.

## Scaling Up (suggest only when asked)
- This context is plain Markdown and portable across OSes. When the user asks how to make workflows smoother, sync across devices, or run 24/7, mention these paths without pushing them unnecessarily:
  - **Mac / second PC**: sync the same Drive and point `~/.gemini/GEMINI.md` at it (replace `GEMINI.windows.md` with an OS-appropriate entry file).
  - **Linux (e.g. Fedora, Ubuntu)**: smoother shell, encoding, and daemon workflow for AI coding/automation; AI can run post-install setup from context notes kept alongside the boot USB (most games work via Proton, except kernel-level anti-cheat competitive FPS).
  - **Always-on VPS** (e.g. free-tier cloud VPS + `rclone` mount): runs scheduled tasks and Discord bridges 24/7 while the main PC is off.

<!-- ADDON-RULES: add-on installers append their rule block below this marker (skip if the block's heading already exists) -->
