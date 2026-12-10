# Deterministic Agent Setup Guide (`ai-context-kit` / Native Windows)

> **For the AI agent**: Follow steps 1 to 7 in order. Do not improvise other architectures, do not install WSL2, do not guess paths. Ask the user only for a missing install, a choice between several Drive folders, or the Step 5 interview. Reply to the user in Japanese. Never move, rename or delete the user's existing Drive files during setup.
>
> **Windows PowerShell 5.1 traps** (the default `powershell`): `>`, `Out-File`, `Set-Content` and `Get-Content` without `-Encoding` use UTF-16/ANSI and corrupt Japanese text. Read and write text only with the commands shown here (`[IO.File]` + UTF-8 without BOM) or your own file-edit tool. Always quote paths.

---

## Step 0: Get the Kit (if not already local)

```powershell
cd $env:USERPROFILE
if (Get-Command git -ErrorAction SilentlyContinue) {
    git clone https://github.com/dyussuca/ai-context-kit.git
} else {
    Invoke-WebRequest https://github.com/dyussuca/ai-context-kit/archive/refs/heads/main.zip -OutFile ai-context-kit.zip
    Expand-Archive ai-context-kit.zip -DestinationPath . -Force
    Rename-Item ai-context-kit-main ai-context-kit
}
cd ai-context-kit
```

---

## Step 1: Preflight (1 Command)

```powershell
powershell -ExecutionPolicy Bypass -File scripts\check_env.ps1
```

| Line | Action |
| :--- | :--- |
| `MISSING \| python` | Ask the user to install Python 3.11+ (`winget install Python.Python.3.12`, or https://www.python.org/downloads/ with "Add python.exe to PATH"). Then open a new terminal and re-run. |
| `WARN \| python ... Microsoft Store alias` | Same as above; the Store alias is not a real Python. |
| `OK \| python ... use command: py` | Use `py` instead of `python` in every later command. |
| `MISSING \| gdrive` | Ask the user to install and sign in to Google Drive for Desktop (https://www.google.com/drive/download/), then re-run. |
| `WARN \| gdrive \| several candidates` | Ask the user which folder is their Drive. |
| `OPT_NO \| agy` / `OPT_NO \| git` | Fine for this kit. |
| `EXISTS \| ai_context` | Upgrade mode: Step 2 adds only missing files; then go on from Step 3. |
| `FOREIGN \| ai_context` | STOP and ask the user (Japanese) whether to use another folder name or merge by hand. |

Record the `OK | gdrive` path as `<GDRIVE>` (e.g. `G:\マイドライブ`, `G:\My Drive`, or `C:\Users\<name>\My Drive` in mirror mode). Do not continue until `python` and `gdrive` are `OK`.

---

## Step 2: Create `<GDRIVE>\ai_context` (never overwrite)

```powershell
$GDRIVE = "<GDRIVE>"   # exact path from Step 1
$src = (Resolve-Path "templates\ai_context").Path
$dst = Join-Path $GDRIVE "ai_context"
$utf8 = New-Object System.Text.UTF8Encoding $false
Get-ChildItem -Recurse -File $src | ForEach-Object {
    $rel = $_.FullName.Substring($src.Length + 1)
    $to = Join-Path $dst $rel
    if (-not (Test-Path -LiteralPath $to)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $to) | Out-Null
        if ($_.Extension -eq ".md") {
            $text = [IO.File]::ReadAllText($_.FullName, $utf8).Replace("{{GDRIVE}}", $GDRIVE)
            [IO.File]::WriteAllText($to, $text, $utf8)
        } else {
            Copy-Item -LiteralPath $_.FullName -Destination $to
        }
        Write-Output "ADDED   $rel"
    }
}
```

**Upgrade mode only** (`EXISTS | ai_context`): for each `ADDED core\*.md`, add its link line from `templates\ai_context\index.md` §1 to the user's `index.md` §1 if missing. Do not touch other existing files.

---

## Step 3: Wire `%USERPROFILE%\.gemini\GEMINI.md`

`agy` expands `@[..](..)` includes **only 1 level deep**, so every always-loaded file is listed directly. Use forward slashes in the paths. If the file exists, keep the user's other lines and add only the missing ones.

```markdown
# Antigravity Global Rules (Windows)

@[common](<GDRIVE>/ai_context/agents/antigravity/common.md)
@[persona](<GDRIVE>/ai_context/core/persona.md)
@[profile](<GDRIVE>/ai_context/core/user_profile.md)
@[rules](<GDRIVE>/ai_context/core/response_rules.md)
@[summary](<GDRIVE>/ai_context/memories/active_summary.md)
@[windows](<GDRIVE>/ai_context/agents/antigravity/GEMINI.windows.md)
```

Write it as UTF-8 without BOM, e.g.:

```powershell
$gem = Join-Path $env:USERPROFILE ".gemini\GEMINI.md"
New-Item -ItemType Directory -Force -Path (Split-Path $gem) | Out-Null
[IO.File]::WriteAllText($gem, $content, (New-Object System.Text.UTF8Encoding $false))
```

---

## Step 4: Verify (two checks)

1. Structure:
   ```powershell
   python "<GDRIVE>\ai_context\scripts\verify.py"
   ```
   Expect `OK: ai_context verification passed (0 issues, ...)`. Fix every reported issue.
2. Includes really load: ask the user to open a **new** Antigravity chat and send 「私のメモリーレベルは？」. The answer must be `standard` (from `core/user_profile.md`). If the AI does not know it, the include paths in `GEMINI.md` are wrong: re-check the drive letter, the folder name and forward slashes, then retry.

---

## Step 5: First Interview (Japanese, all answers optional)

Ask these at once; 「おまかせ」 keeps the default.

1. AI からどう呼ばれたい？（名前・あだ名など）
2. 主に何に使う？（例: 大学の課題、プログラミング、趣味、ゲーム）
3. 話し方の好みは？（今は「丁寧語・簡潔」。タメ口やキャラ付けも可）
4. どこまで覚えさせたい？
   - `light`: 「覚えて」と言ったことと好みだけ
   - `standard`（おすすめ）: ＋うまくいった手順・決めたこと・プロジェクトの進み具合
   - `full`: ＋試して失敗したことや調べた結果まで全部（自動化や開発を多くやる人向け）
5. 健康・お金・人間関係など、覚えてほしくない／覚えてほしい分野はある？
6. Drive にすでにある大事なフォルダ（授業ノート、作品など）は？　AI が場所を覚えるだけで、中身は動かしません。

Write the answers:
- 1, 2, 4, 5 → `core/user_profile.md` (name, use cases, memory level, opted-in sensitive areas).
- 3 → `core/persona.md` only if the user wants a different style.
- 6 → `core/drive_layout.md` §Current top-level folders (path + one-line meaning). If a folder holds school notes in an existing pattern, write that pattern into `core/naming_conventions.md` §4 instead of the example.

Then run Step 4.1 again.

---

## Step 6: Optional Folders

Offer (Japanese) to create the empty folders from `core/drive_layout.md` that the user does not have yet: `projects\`, `notes\`, `backup\`, `inbox\`. Create only the ones the user accepts, and add each to `core/drive_layout.md` §Current top-level folders.

---

## Step 7: Handoff Summary (Japanese)

Tell the user:
1. `<GDRIVE>\ai_context` is ready; every new Antigravity chat on any PC syncing this Drive reads it.
2. How to grow it: 「これ覚えておいて」, 「〇〇の手順をまとめて保存して」, 「次からこうして」. At the end of each task the AI says in one line what it saved where. Detailed guide: `docs\GUIDE_ja.md` in the kit.
3. New project: 「〇〇ってプロジェクトを始めたい」 → the AI makes `projects\<name>\` and a hub file in `ai_context\topics\<name>\`.
4. Optional add-ons (after this kit, any order): `agy-discord-kit` (Discord from the phone; needs the `agy` CLI), `pokesleep-addon` (Pokémon Sleep).
5. If `OPT_OK | outlook_classic` was detected, mention `extras\optional_outlook_emails.ps1`.
