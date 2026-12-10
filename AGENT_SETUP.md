# Deterministic Agent Setup Guide (`ai-context-kit` / Native Windows)

> **For the AI agent**: Follow steps 1 to 6 in order. Do not improvise alternative architectures, do not install WSL2, and do not guess missing paths. Ask the user ONLY when a missing prerequisite install or the Step 5 interview requires it. Reply to the user in Japanese.

---

## Step 1: Preflight (1 Command)

Run from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\check_env.ps1
```

- **`MISSING | agy`**: Ask the user to install and sign in to Antigravity CLI (`agy`), then re-run.
- **`MISSING | python`**: Ask the user to install Python 3.11+ from https://www.python.org/downloads/ (check "Add python.exe to PATH").
- **`MISSING | gdrive`**: Ask the user to install & sign in to Google Drive for Desktop (https://www.google.com/drive/download/).
- Record the detected Drive root as `<GDRIVE>` (e.g. `G:\マイドライブ`).
- **`EXISTS | ai_context`**: an `ai_context` already exists. Do NOT copy templates over it; skip to Step 3 and only re-wire/verify.

Do not continue until `agy`, `python`, and `gdrive` are `OK`.

---

## Step 2: Create `<GDRIVE>\ai_context`

Copy every template file that does not exist yet (never overwrite):

```powershell
$src = (Resolve-Path "templates\ai_context").Path
$dst = "<GDRIVE>\ai_context"
Get-ChildItem -Recurse -File $src | ForEach-Object {
    $rel = $_.FullName.Substring($src.Length + 1)
    $to = Join-Path $dst $rel
    if (-not (Test-Path -LiteralPath $to)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $to) | Out-Null
        Copy-Item -LiteralPath $_.FullName -Destination $to
    }
}
```

If `<GDRIVE>` is NOT `G:\マイドライブ`, replace that path string in:
- `<GDRIVE>\ai_context\core\user_profile.md`
- `<GDRIVE>\ai_context\agents\antigravity\GEMINI.windows.md`

---

## Step 3: Wire `%USERPROFILE%\.gemini\GEMINI.md`

**CRITICAL**: `agy` expands `@[..](..)` includes **only 1 level deep**. List all files directly (forward slashes inside the parentheses). If the file already exists, keep the user's other lines and add only the missing ones:

```markdown
# Antigravity Global Rules (Windows)

@[agents/antigravity/common.md](<GDRIVE>/ai_context/agents/antigravity/common.md)
@[core/persona.md](<GDRIVE>/ai_context/core/persona.md)
@[agents/antigravity/GEMINI.windows.md](<GDRIVE>/ai_context/agents/antigravity/GEMINI.windows.md)
```

---

## Step 4: Verify

```powershell
python "<GDRIVE>\ai_context\scripts\verify.py"
```

Expect: `OK: ai_context verification passed (0 issues).` Fix any reported issue before continuing.

---

## Step 5: Short First Interview (Japanese, optional answers)

Ask these three questions at once, then write the answers into `core\user_profile.md` (and the tone into `core\persona.md` if the user wants a different style):

1. AI からどう呼ばれたい？（名前・あだ名・呼び捨てなど）
2. 主に何に使う予定？（例: 大学の課題、プログラミング、趣味、ゲーム）
3. 話し方の好みは？（今の設定は「丁寧語・簡潔」。タメ口やキャラ付けも可）

---

## Step 6: Handoff Summary (Japanese)

Tell the user:
1. `<GDRIVE>\ai_context` is ready. Any Antigravity session now reads it at start, on every PC that syncs the same Drive.
2. How to grow it: say 「これ覚えておいて」 or 「〇〇の手順をまとめて保存して」 and the AI writes it to `topics/` with a link in `index.md`.
3. Optional add-ons (install AFTER this kit, in any order):
   - `agy-discord-kit`: talk to the AI from Discord on the phone (bot runs on this PC).
   - `pokesleep-addon`: Pokémon Sleep IV evaluation & box management.
4. If `OPT_OK | outlook_classic` was detected, mention `extras\optional_outlook_emails.ps1` (Classic Outlook mail reader).
