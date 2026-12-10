# ai-context-kit

AI アシスタントの「記憶」を **Google Drive (`ai_context/`)** にまとめておくための土台キットです。
会話で分かったこと・手順・好みを Drive に書きためるので、PC やモデルが変わっても文脈が途切れません。
Windows + **Antigravity (`agy`)** 向けです。

---

## 使い方（これだけ）

Windows PC で **Antigravity** を開き、下の文章をそのままコピペして送信してください。
環境チェック → Drive に `ai_context` 作成 → Antigravity への接続 → 動作確認 → かんたんな質問（呼び方・用途・口調・どこまで覚えるか）まで、AI が順番にやってくれます。

**必要なもの**: Windows 10/11、Antigravity、Google ドライブ パソコン版（ログイン済み）、Python 3.11 以上（無ければ AI が案内します）。git は無くても大丈夫です。

入れたあとの育て方（Drive の整理・命名規則・どこまで覚えさせるか）は **[docs/GUIDE_ja.md](docs/GUIDE_ja.md)** にまとめています。

```text
https://github.com/dyussuca/ai-context-kit をローカルに取得して（git が無ければ ZIP で）、
中の AGENT_SETUP.md の手順どおりに、私の Windows PC に環境を構築してください。
インストールが必要なものがあれば、そのときだけ声をかけてください。
```

---

## 仕組み（Modular v2）

- 起動時に読むのは `index.md`・`core/`・`memories/active_summary.md` などの小さなファイルだけ。詳細は `topics/<分野>/` に置いて、必要なときだけ読みます（トークン節約）。
- 何をどこまで覚えるかは「メモリーレベル」（light / standard / full）で選べます。
- ファイル名・フォルダの置き場所のルール（`core/naming_conventions.md`, `core/drive_layout.md`）も最初から入っていて、AI はそれに従って整理します。
- パスワードやトークンは Drive に書かないルールが最初から入っています。
- `scripts/verify.py` で、リンク切れ・文字化け・命名違反・目次に載っていないメモ・秘密情報らしき文字列を機械的にチェックできます。
- 初期セットアップは Windows 向けですが、中身はテキスト集なので Mac・Linux（Fedora / Ubuntu 等）・VPS にも同じ記憶のまま広げられます（選択肢の詳細は [docs/GUIDE_ja.md](docs/GUIDE_ja.md) §7）。

## アドオン（土台を入れたあとで、必要なものだけ）

| アドオン | できること |
|---|---|
| [agy-discord-kit](https://github.com/dyussuca/agy-discord-kit) | スマホの Discord から PC の AI と話せる（PC 常駐 Bot） |
| [pokesleep-addon](https://github.com/dyussuca/pokesleep-addon) | ポケモンスリープの個体評価・手持ち管理・攻略ノート一式 |

どのアドオンも同じ `ai_context` に 1 行ずつ登録されるだけなので、入れる順番は自由で、重複もしません（仕様: `docs/ADDON_CONTRACT.md`）。

## 構成

- `AGENT_SETUP.md`: AI エージェント向けのセットアップ手順（英語・低トークン）
- `scripts/check_env.ps1`: 環境チェック
- `templates/ai_context/`: Drive に置く雛形と `verify.py`
- `docs/GUIDE_ja.md`: 入れたあとの運用ガイド（人間向け）
- `docs/ADDON_CONTRACT.md`: アドオンの作り方・入れ方のルール
- `extras/optional_outlook_emails.ps1`: Classic Outlook のメールを AI に読ませるおまけ
