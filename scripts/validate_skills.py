"""Zero-dependency validator for Antigravity SKILL.md frontmatter, links, duplicates, and dependency honesty."""

from __future__ import annotations

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

FRONTMATTER_RE = re.compile(r"^---\r?\n(.*?)\r?\n---\r?\n?(.*)$", re.S)
MD_LINK_RE = re.compile(r"\[[^\]]*\]\(([^)\s]+(?:\s+[^)]*)?)\)")


def parse_simple_yaml_frontmatter(raw: str) -> tuple[dict[str, object], list[str]]:
    """Parse YAML frontmatter subset used in SKILL.md using stdlib only."""
    errors: list[str] = []
    data: dict[str, object] = {}
    lines = raw.splitlines()
    i = 0
    while i < len(lines):
        line = lines[i]
        if not line.strip() or line.lstrip().startswith("#"):
            i += 1
            continue
        if line[0].isspace():
            # Nested block (e.g., metadata:) - advance until next top-level key
            i += 1
            continue
        if ":" not in line:
            errors.append(f"Invalid YAML line in frontmatter: {line!r}")
            i += 1
            continue
        key, rest = line.split(":", 1)
        key = key.strip()
        val = rest.strip()
        if val in (">", ">-", "|", "|-"):
            block_lines: list[str] = []
            i += 1
            while i < len(lines) and (lines[i].startswith(" ") or lines[i].startswith("\t") or not lines[i].strip()):
                block_lines.append(lines[i].strip())
                i += 1
            data[key] = " ".join(x for x in block_lines if x).strip()
            continue
        if not val:
            # Nested map or list on subsequent lines
            nested: list[str] = []
            i += 1
            while i < len(lines) and (lines[i].startswith(" ") or lines[i].startswith("\t") or not lines[i].strip()):
                if lines[i].strip():
                    nested.append(lines[i].strip())
                i += 1
            data[key] = nested
            continue
        if (val.startswith('"') and val.endswith('"')) or (val.startswith("'") and val.endswith("'")):
            val = val[1:-1]
        data[key] = val
        i += 1
    return data, errors


def check_relative_links(skill_dir: Path, md_file: Path) -> list[str]:
    """Verify local relative markdown links resolve inside skill_dir (or documented studio root)."""
    missing: list[str] = []
    text = md_file.read_text(encoding="utf-8", errors="replace")
    # Strip fenced code blocks and inline code spans so code examples don't trigger false positives
    text_no_code = re.sub(r"```.*?```", "", text, flags=re.S)
    text_no_code = re.sub(r"`[^`\n]+`", "", text_no_code)
    for m in MD_LINK_RE.finditer(text_no_code):
        raw_target = m.group(1).strip()
        # Handle optional title: path "title"
        target = raw_target.split()[0].strip("<>")
        if (
            not target
            or target.startswith(("http://", "https://", "mailto:", "#", "/"))
            or target.startswith("<")
        ):
            continue
        # Strip #anchor or ?query
        target_path_only = target.split("#", 1)[0].split("?", 1)[0]
        if not target_path_only:
            continue
        # Allow ap-skills documenting catalog links at studio or repo root
        if skill_dir.name == "ap-skills" and target_path_only in ("../../CATALOGUE.md", "../../catalog/CATALOGUE.md"):
            continue
        resolved = (md_file.parent / target_path_only).resolve()
        if not resolved.exists():
            missing.append(f"{md_file.relative_to(skill_dir)} -> {target_path_only}")
    return missing


def validate_skill_root(root: Path, label: str, builtin_names: set[str]) -> dict:
    issues: list[str] = []
    warnings: list[str] = []
    seen_names: dict[str, str] = {}
    skill_count = 0

    if not root.exists():
        return {"label": label, "path": str(root), "exists": False, "skill_count": 0, "issues": [f"Missing root: {root}"], "warnings": []}

    for d in sorted(root.iterdir()):
        if not d.is_dir() or d.name.startswith("."):
            continue
        skill_count += 1
        skill_md = d / "SKILL.md"
        if not skill_md.is_file():
            issues.append(f"[{d.name}] Missing SKILL.md")
            continue

        content = skill_md.read_text(encoding="utf-8-sig", errors="replace")
        fm_match = FRONTMATTER_RE.match(content)
        if not fm_match:
            issues.append(f"[{d.name}] Missing or malformed YAML frontmatter delimiters (---)")
            continue

        fm_data, yaml_errs = parse_simple_yaml_frontmatter(fm_match.group(1))
        for e in yaml_errs:
            issues.append(f"[{d.name}] {e}")

        name = fm_data.get("name")
        desc = fm_data.get("description")
        if not isinstance(name, str) or not name.strip():
            issues.append(f"[{d.name}] Missing required frontmatter field 'name'")
        else:
            name_clean = name.strip()
            if name_clean != d.name:
                issues.append(f"[{d.name}] Frontmatter name '{name_clean}' does not match folder name '{d.name}'")
            if not re.match(r"^[a-z0-9][a-z0-9-]*$", name_clean):
                issues.append(f"[{d.name}] Invalid skill name '{name_clean}' (must be lowercase alphanumeric/hyphens)")
            low = name_clean.lower()
            if low in seen_names:
                issues.append(f"[{d.name}] Duplicate skill name '{name_clean}' (collides with {seen_names[low]})")
            seen_names[low] = d.name
            if low in builtin_names:
                warnings.append(f"[{d.name}] Name '{name_clean}' overlaps an Antigravity built-in skill")

        if not isinstance(desc, str) or len(desc.strip()) < 10:
            issues.append(f"[{d.name}] Missing or too-short frontmatter field 'description'")

        # Check relative links in SKILL.md
        missing_links = check_relative_links(d, skill_md)
        for ml in missing_links:
            issues.append(f"[{d.name}] Broken relative reference: {ml}")

    return {
        "label": label,
        "path": str(root),
        "exists": True,
        "skill_count": skill_count,
        "issues": issues,
        "warnings": warnings,
    }


def probe_dependencies() -> dict[str, bool]:
    """Truthfully probe optional third-party tools so none are falsely reported as installed."""
    def py_mod(mod: str) -> bool:
        try:
            r = subprocess.run([sys.executable, "-c", f"import {mod}"], capture_output=True, timeout=5)
            return r.returncode == 0
        except Exception:
            return False

    return {
        "python": True,
        "git": shutil.which("git") is not None,
        "node": shutil.which("node") is not None,
        "agy": shutil.which("agy") is not None,
        "ap": shutil.which("ap") is not None,
        "bun": shutil.which("bun") is not None,
        "graphifyy_python_pkg": py_mod("graphify"),
        "agent_browser_cli": shutil.which("agent-browser") is not None,
        "hyperframes_cli": shutil.which("hyperframes") is not None,
        "remotion_cli": shutil.which("remotion") is not None,
    }


def main() -> int:
    if len(sys.argv) >= 3 and sys.argv[1] == "--input":
        payload = json.loads(Path(sys.argv[2]).read_text(encoding="utf-8-sig"))
    else:
        payload = json.loads(sys.stdin.read())
    roots = payload.get("roots", [])
    builtin_names = set(n.lower() for n in payload.get("builtin_names", []))

    results = [validate_skill_root(Path(r["path"]), r["label"], builtin_names) for r in roots]
    deps = probe_dependencies()

    out = {"roots": results, "dependencies": deps}
    print(json.dumps(out, indent=2))
    has_issues = any(len(r["issues"]) > 0 for r in results)
    return 1 if has_issues else 0


if __name__ == "__main__":
    raise SystemExit(main())
