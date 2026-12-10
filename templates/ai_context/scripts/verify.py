#!/usr/bin/env python3
"""Deterministic health check for ai_context (frontmatter, relative links, Python syntax)."""

from __future__ import annotations

import py_compile
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LINK_RE = re.compile(r"\[[^\]]+\]\(([^)#]+)\)")


def check_frontmatter(md_path: Path) -> list[str]:
    text = md_path.read_text(encoding="utf-8", errors="replace")
    if not text.startswith("---\n"):
        return [f"MISSING_FRONTMATTER: {md_path.relative_to(ROOT)}"]
    end = text.find("\n---\n", 4)
    if end == -1:
        return [f"UNCLOSED_FRONTMATTER: {md_path.relative_to(ROOT)}"]
    header = text[4:end]
    issues = []
    for key in ("entity:", "updated_at:"):
        if key not in header:
            issues.append(f"MISSING_KEY({key}): {md_path.relative_to(ROOT)}")
    return issues


def check_links(md_path: Path) -> list[str]:
    text = md_path.read_text(encoding="utf-8", errors="replace")
    issues = []
    for target in LINK_RE.findall(text):
        if target.startswith(("http://", "https://", "mailto:", "file://")):
            continue
        resolved = (md_path.parent / target).resolve()
        if not resolved.exists():
            issues.append(f"BROKEN_LINK: {md_path.relative_to(ROOT)} -> {target}")
    return issues


def main() -> int:
    issues: list[str] = []

    # 1. Check core/index/memories/topics markdown files
    for sub in ("index.md", "core", "memories", "topics"):
        p = ROOT / sub
        files = [p] if p.is_file() else sorted(p.rglob("*.md")) if p.is_dir() else []
        for md in files:
            if "archives" in md.parts:
                continue
            issues.extend(check_frontmatter(md))
            issues.extend(check_links(md))

    # 2. Check Python syntax under scripts/
    for py in sorted((ROOT / "scripts").rglob("*.py")):
        try:
            py_compile.compile(str(py), doraise=True)
        except py_compile.PyCompileError as e:
            issues.append(f"PY_SYNTAX_ERROR: {py.relative_to(ROOT)}: {e}")

    if issues:
        print(f"FAILED ({len(issues)} issue(s)):")
        for item in issues:
            print(f"  - {item}")
        return 1

    print("OK: ai_context verification passed (0 issues).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
