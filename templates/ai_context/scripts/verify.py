#!/usr/bin/env python3
"""Deterministic health check for ai_context.

Errors (exit 1): missing frontmatter, broken relative links, Python syntax errors,
non-UTF-8 files (e.g. UTF-16 written by Windows PowerShell 5.1), file/folder names
that break core/naming_conventions.md, topic folders not linked from index.md.
Warnings (exit 0): an oversized active_summary.md, strings that look like secrets.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LINK_RE = re.compile(r"\[[^\]]+\]\(([^)#]+)\)")
NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]*$")  # ASCII names only
ACTIVE_SUMMARY_LIMIT = 8000  # characters; move detail to topics/ beyond this
SECRET_RES = [
    re.compile(r"ghp_[A-Za-z0-9]{30,}"),  # GitHub token
    re.compile(r"sk-[A-Za-z0-9_-]{20,}"),  # API keys (OpenAI/Anthropic style)
    re.compile(r"AIza[0-9A-Za-z_-]{35}"),  # Google API key
    re.compile(r"[MN][A-Za-z\d]{23,}\.[\w-]{6}\.[\w-]{27,}"),  # Discord bot token
    re.compile(r"(?i)\b(password|passwd|pwd)\s*[:=]\s*\S{4,}"),
]
SKIP_DIRS = {"archives", "__pycache__", ".git"}


def rel(p: Path) -> str:
    return p.relative_to(ROOT).as_posix()


def read_text(p: Path, issues: list[str]) -> str | None:
    raw = p.read_bytes()
    if raw.startswith((b"\xff\xfe", b"\xfe\xff")) or b"\x00" in raw[:2000]:
        issues.append(f"NOT_UTF8 (UTF-16?): {rel(p)} - rewrite as UTF-8 without BOM")
        return None
    try:
        text = raw.decode("utf-8-sig")  # tolerate a BOM
    except UnicodeDecodeError:
        issues.append(f"NOT_UTF8: {rel(p)} - rewrite as UTF-8 without BOM")
        return None
    return text.replace("\r\n", "\n")


def check_frontmatter(p: Path, text: str) -> list[str]:
    if not text.startswith("---\n"):
        return [f"MISSING_FRONTMATTER: {rel(p)}"]
    end = text.find("\n---\n", 4)
    if end == -1:
        return [f"UNCLOSED_FRONTMATTER: {rel(p)}"]
    header = text[4:end]
    return [f"MISSING_KEY({k}): {rel(p)}" for k in ("entity:", "updated_at:") if k not in header]


def check_links(p: Path, text: str) -> list[str]:
    issues = []
    for target in LINK_RE.findall(text):
        target = target.strip()
        if target.startswith(("http://", "https://", "mailto:", "file://")):
            continue
        if not (p.parent / target).resolve().exists():
            issues.append(f"BROKEN_LINK: {rel(p)} -> {target}")
    return issues


def main() -> int:
    issues: list[str] = []
    warnings: list[str] = []

    # 1. Names (see core/naming_conventions.md)
    for path in sorted(ROOT.rglob("*")):
        parts = path.relative_to(ROOT).parts
        if any(x in SKIP_DIRS for x in parts) or path.name.startswith("."):
            continue
        if not NAME_RE.match(path.name):
            issues.append(f"BAD_NAME: {rel(path)} - use ASCII letters, digits, '-', '_' (no spaces/Japanese)")

    # 2. Markdown: encoding, frontmatter, links, secrets
    md_files = [ROOT / "index.md"]
    for sub in ("core", "memories", "topics"):
        if (ROOT / sub).is_dir():
            md_files += sorted((ROOT / sub).rglob("*.md"))
    for md in md_files:
        if not md.exists() or any(x in SKIP_DIRS for x in md.parts):
            continue
        text = read_text(md, issues)
        if text is None:
            continue
        issues += check_frontmatter(md, text)
        issues += check_links(md, text)
        for rx in SECRET_RES:
            if rx.search(text):
                warnings.append(f"POSSIBLE_SECRET: {rel(md)} matches /{rx.pattern[:24]}.../ - secrets belong outside Drive")

    # 3. Setup placeholders must be gone (AGENT_SETUP.md Step 2)
    for md in sorted(ROOT.rglob("*.md")):
        if any(x in SKIP_DIRS for x in md.parts):
            continue
        if "{{GDRIVE}}" in (read_text(md, []) or ""):
            issues.append(f"UNSET_PLACEHOLDER: {rel(md)} still contains {{{{GDRIVE}}}}")

    # 3b. Every topic folder is reachable from index.md
    index_text = read_text(ROOT / "index.md", issues) or ""
    if (ROOT / "topics").is_dir():
        for topic in sorted(d for d in (ROOT / "topics").iterdir() if d.is_dir()):
            if f"topics/{topic.name}/" not in index_text:
                issues.append(f"ORPHAN_TOPIC: topics/{topic.name}/ is not linked from index.md")

    # 4. active_summary.md stays small
    summary = ROOT / "memories" / "active_summary.md"
    if summary.exists():
        size = len(read_text(summary, issues) or "")
        if size > ACTIVE_SUMMARY_LIMIT:
            warnings.append(
                f"LARGE_ACTIVE_SUMMARY: {size} chars > {ACTIVE_SUMMARY_LIMIT} - move details to topics/, history to memories/archives/"
            )

    # 5. Python syntax under scripts/
    for py in sorted((ROOT / "scripts").rglob("*.py")):
        try:
            compile(py.read_bytes(), str(py), "exec")  # no __pycache__ written into Drive
        except (SyntaxError, ValueError) as e:
            issues.append(f"PY_SYNTAX_ERROR: {rel(py)}: {e}")

    for w in warnings:
        print(f"WARN: {w}")
    if issues:
        print(f"FAILED ({len(issues)} issue(s)):")
        for item in issues:
            print(f"  - {item}")
        return 1
    print(f"OK: ai_context verification passed (0 issues, {len(warnings)} warning(s)).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
