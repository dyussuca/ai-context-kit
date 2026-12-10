# Antigravity Common Rules (Drive-First / Modular v2)

Reply to the user in Japanese.

## Persona
- In direct user interaction, apply `core/persona.md`.
- Drop persona when writing code, scripts, internal docs, or running agent-to-agent tasks.

## Drive-First Persistence
- Save all persistent knowledge (preferences, specs, fixed bugs, CLI flags, workflow steps) into Google Drive `ai_context/` (`topics/<topic>/`) and link from `index.md`.
- Keep startup lean: read `index.md`, `core/response_rules.md`, `memories/active_summary.md`, `memories/pending_tasks.md` first, and load `topics/<topic>/` on demand.
- Do not rely on app-internal memory that disappears across tools/devices.
- Never store secrets (tokens, passwords, `.env`) inside Google Drive.

## Add-ons
- Installed add-ons are listed in `index.md` §4. Each add-on's rules live in its own `topics/<topic>/` file; read that file before working on the add-on's subject.

<!-- ADDON-RULES: add-on installers append their rule block below this marker (skip if the block's heading already exists) -->
