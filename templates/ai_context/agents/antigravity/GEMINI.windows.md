# Antigravity Entry (Native Windows)

- **Context root**: `G:\マイドライブ\ai_context\` (adjust drive letter if your Google Drive for Desktop mounts elsewhere).
- **Important `agy` trap**: `~/.gemini/GEMINI.md` expands `@[..](..)` includes **only 1 level deep**. List `common.md`, `core/persona.md`, and `GEMINI.windows.md` directly inside `%USERPROFILE%\.gemini\GEMINI.md` (do not nest `@[..](..)` inside included files).
- **Sync**: Google Drive for Desktop auto-syncs writes to `G:\マイドライブ\ai_context\`.
- **Verification**: Run `python G:\マイドライブ\ai_context\scripts\verify.py` after structural edits.
