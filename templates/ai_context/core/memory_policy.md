---
entity: MEMORY_POLICY
updated_at: 2026-12-10
version: 1.0.0
---
# Memory Policy (what to save, where, when)

Test for every candidate: **would a future session (another model, another PC) have to ask again or re-discover this?** If yes, save it. If it can be re-read from a file, the code or the web in one step, save only the pointer.

## 1. Memory level (chosen by the user; current value in `core/user_profile.md`)
| Level | Saves | Good for |
| :--- | :--- | :--- |
| `light` | explicit 「覚えて」 requests, preferences, open tasks | casual chat use |
| `standard` (default) | `light` + verified procedures, fixes, decisions, project status | study + small projects |
| `full` | `standard` + every reproducible finding: exact commands, failed attempts, setup snapshots, research results | heavy automation, many projects |

## 2. Save
- **Preferences and decisions**, with date, source and reason: `- Prefers X over Y (user, 2026-12-10): reason.`
- **Corrections from the user**: update the rule where it lives (do not append a second, conflicting rule).
- **Verified procedures** with exact commands and where they run (PC / phone / server).
- **Failures**: symptom, root cause, the fix that worked, and what did not work.
- **Environment state**: installed tools, versions, paths, device names.
- **Project status**: what is done, what is next, how to verify.
- **Open tasks** with due dates: `memories/pending_tasks.md`.

## 3. Do not save
- Secrets (passwords, tokens, keys, `.env` content), ID card / bank numbers.
- Raw chat transcripts or long pasted output (summarize the result instead).
- Anything re-derivable in one step (file contents, code, git history, public docs) - save the pointer.
- Guesses: verify first; if it must be written unverified, tag it `(unverified)`.
- Details about other people beyond what a task needs.
- Sensitive areas (health, money, relationships) unless the user opted in for that area.

## 4. Where
| What | File |
| :--- | :--- |
| Who the user is, devices, Drive root, memory level | `core/user_profile.md` |
| How the AI must behave | `core/response_rules.md` |
| Current state + pointers (short) | `memories/active_summary.md` |
| Open tasks | `memories/pending_tasks.md` |
| Details of one subject or project | `topics/<topic>/<name>.md` + one line in `index.md` |
| Finished tasks, old logs | `memories/archives/YYYY-MM.md` |

## 5. When
- Immediately when the user says 「覚えて」 / 「保存して」 / 「次からこうして」.
- **Save pass at the end of every task**: list what was learned, write it, and tell the user in one line what was saved where.
- When a fact changes: edit it in place and bump `updated_at`; never keep two versions of one fact (DRY).

## 6. Keep it tidy
- `active_summary.md`: status + pointers only, under ~8,000 characters (`verify.py` warns). Move detail to `topics/`.
- Done items in `pending_tasks.md`: move to `memories/archives/YYYY-MM.md` at least monthly.
- A topic file over ~300 lines: split it into sub-files and keep a short hub.
- Run `python scripts/verify.py` after structural edits.
