---
entity: NAMING_CONVENTIONS
updated_at: 2026-12-10
version: 1.0.0
---
# Naming Conventions

One pattern per kind of thing, written down here, checked by `scripts/verify.py` where possible. When the user picks a different pattern, edit this file first, then follow it everywhere.

## 1. Inside `ai_context/` (enforced by `verify.py` `BAD_NAME`)
- ASCII only: letters, digits, `-`, `_`, `.`. No spaces, no Japanese (agents, shells and URLs handle these reliably).
- Files: `snake_case.md` (e.g. `exam_schedule.md`). Topic folders: one short English noun (`school`, `health`, `money`, `games`).
- Dated records: `<subject>_YYYY-MM-DD.md` (e.g. `laptop_setup_2026-12-10.md`).
- Monthly archives: `memories/archives/YYYY-MM.md`.
- Japanese stays allowed **inside** files (proper nouns, UI literals, exact headings) in backticks.

## 2. Dates and numbers (everywhere)
- Dates: ISO `YYYY-MM-DD` (sorts correctly). Timestamps in files: `YYYY-MM-DD HH:MM` local time.
- Sequence numbers: zero-padded so they sort (`01_`, `02_` ... ; `第03回`, not `第3回`).

## 3. Drive folders outside `ai_context/` (layout: `core/drive_layout.md`)
- Human folders (notes, vaults) may use Japanese names; the user reads them.
- `projects/<project-name>/`: lowercase ASCII `kebab-case` (build tools such as Node, Gradle and Python venvs break on spaces and non-ASCII paths).
- Backups: `<what>_YYYYMMDD.zip` (or `.tgz`).

## 4. Domain patterns (fill in per user; examples)
- School notes (example): `<YEAR>-<course>/<YEAR>-<course>_第NN回/<YEAR>-<course>_第NN回<kind>.<ext>` where `<kind>` is `講義ノート` / `講義` (slides PDF) / `課題`.
  - e.g. `2026-線形代数/2026-線形代数_第03回/2026-線形代数_第03回講義ノート.md`
  - Course-wide info (syllabus, grading, exam dates) lives once in `<YEAR>-<course>_Overview.md`, not in session notes.
- Add one bullet per new domain the user defines (photos, receipts, game data, ...).
