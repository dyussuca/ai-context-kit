---
entity: DRIVE_LAYOUT
updated_at: 2026-12-10
version: 1.0.0
---
# Drive Layout

`<GDRIVE>` = the Google Drive for Desktop root recorded in `core/user_profile.md`. Create a top-level folder only when the first file for it appears; record every new one here.

```text
<GDRIVE>/
├─ ai_context/          AI memory: rules, state, specs, pointers. Small text files only.
├─ projects/<name>/     one folder per project (code, assets, its own README)
├─ notes/               human-written notes / Obsidian vault (e.g. notes/2026/lectures/)
├─ <domain vault>/      large data of one domain, e.g. game data from an add-on
├─ backup/              dated snapshots (<what>_YYYYMMDD.zip)
└─ inbox/               quick drops from the phone; the AI files them, then moves them to inbox/_done/
```

## Rules
1. **`ai_context` holds knowledge and pointers, not data.** PDFs, photos, spreadsheets, game boxes, recordings go to their own folder; `ai_context` keeps the path and what it means.
2. **One project = one folder + one hub file.** Code and assets in `projects/<name>/`; the AI's knowledge about it in `ai_context/topics/<name>/<name>.md`, linked from `index.md`. Hub file sections: Purpose, Paths, How to run, How to verify, Status, Decisions (dated), Open items.
3. **Keep heavy, machine-made folders off Drive.** `node_modules/`, `.venv/`, build output, caches: put them outside Drive (e.g. `%USERPROFILE%\.venvs\<name>`) or exclude them; Drive sync on thousands of small files stalls the PC. For code under git, prefer a local clone (e.g. `%USERPROFILE%\src\<name>`) pushed to GitHub, with only the hub file in Drive.
4. **Secrets never on Drive**: tokens, passwords, `.env`, `config.json` with keys stay in the local machine (e.g. `%USERPROFILE%\.secrets\` or the add-on's local folder).
5. **Do not edit the same file from two devices at once**: Drive then creates `(1)` conflict copies. If one appears, merge it and delete the copy.
6. **Deleting**: Drive keeps deleted files in its trash for 30 days and most files keep about 30 days of version history; still ask the user before deleting anything outside `ai_context`.

## Current top-level folders
- `ai_context/` (this kit)
