# Add-on Contract (for add-on authors and installing agents)

An add-on extends an existing `<GDRIVE>\ai_context\` created by `ai-context-kit`. It never ships its own copy of the base templates.

## Rules
1. **Prerequisite**: `<GDRIVE>\ai_context\index.md` must exist and contain `<!-- ADDONS:`. If not, stop and tell the user to install `ai-context-kit` first.
2. **Own one topic folder**: put the add-on's rules in `ai_context\topics\<topic>\` (Markdown with `entity:` / `updated_at:` frontmatter; ASCII file and folder names per `core\naming_conventions.md`, so `verify.py` passes). Write text as UTF-8 without BOM.
3. **Register with one line** under the `<!-- ADDONS: ... -->` marker in `index.md`:
   `- **<Add-on name>** (`<repo>` vX.Y): [<Title>](topics/<topic>/<file>.md) — one-line purpose`
   Skip if a line with the same `(`<repo>`` already exists (idempotent).
4. **Optional rule block**: append at most one short block under `<!-- ADDON-RULES: ... -->` in `agents\antigravity\common.md`, starting with the heading `### Add-on: <repo>`. Skip if that heading already exists.
5. **Active summary**: add one bullet to `memories\active_summary.md` §Current State.
6. **Large data vaults** (game data, notes) live in their own top-level Drive folder (e.g. `<GDRIVE>\ポケスリ\`), linked from the topic file. Copy files one by one and **never overwrite an existing file**, so re-running an installer is safe and keeps the user's data.
7. **Secrets** (tokens, `.env`, `config.json`) stay in the local clone, never in Drive.
8. Finish with `python <GDRIVE>\ai_context\scripts\verify.py` → `OK`.

## Uninstall
Delete the add-on's `topics/<topic>/` folder, its `index.md` line, its rule block and its active-summary bullet. Data vaults are left for the user to delete.
