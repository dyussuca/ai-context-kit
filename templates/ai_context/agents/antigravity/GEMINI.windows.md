# Antigravity Entry (Native Windows)

- **Context root**: `{{GDRIVE}}\ai_context\` (set by setup).
- **`agy` include trap**: `%USERPROFILE%\.gemini\GEMINI.md` expands `@[..](..)` includes **only 1 level deep**. Every always-loaded file is listed there directly; do not nest `@[..](..)` inside included files. Included files are read at session start: after editing one, a new session picks it up.
- **Sync**: Google Drive for Desktop uploads writes automatically; another PC signed in to the same account sees them within minutes.
- **Encoding**: UTF-8 without BOM (`core/response_rules.md` §3).
- **Verification**: `python "{{GDRIVE}}\ai_context\scripts\verify.py"` after structural edits.
