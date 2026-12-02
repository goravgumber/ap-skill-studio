"""Automated validation suite for AP Skill Studio public distribution."""

from __future__ import annotations

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
SKILLS_DIR = REPO_ROOT / "skills"
CATALOG_DIR = REPO_ROOT / "catalog"
VALIDATOR_SCRIPT = REPO_ROOT / "scripts" / "validate_skills.py"


def test_manifest_matches_exported_skills() -> None:
    manifest = json.loads((CATALOG_DIR / "manifest.json").read_text(encoding="utf-8"))
    skill_dirs = sorted(d.name for d in SKILLS_DIR.iterdir() if d.is_dir() and not d.name.startswith("."))
    manifest_names = sorted(s["name"] for s in manifest["skills"])

    assert manifest["total_bundled_skills"] == len(skill_dirs) == 57
    assert skill_dirs == manifest_names
    assert "remotion-best-practices" not in skill_dirs
    assert "agent-browser" not in skill_dirs


def test_validator_passes_with_zero_issues() -> None:
    payload = json.dumps({
        "roots": [{"label": "repo-skills", "path": str(SKILLS_DIR)}],
        "builtin_names": [],
    })
    proc = subprocess.run(
        [sys.executable, str(VALIDATOR_SCRIPT)],
        input=payload,
        text=True,
        capture_output=True,
        check=False,
    )
    assert proc.returncode == 0, f"Validator failed:\n{proc.stdout}\n{proc.stderr}"
    report = json.loads(proc.stdout)
    root_res = report["roots"][0]
    assert root_res["skill_count"] == 57
    assert root_res["issues"] == []
    assert root_res["warnings"] == []


def test_plugin_json_and_components() -> None:
    plugin = json.loads((REPO_ROOT / "plugin.json").read_text(encoding="utf-8"))
    allowed_keys = {
        "name",
        "displayName",
        "version",
        "description",
        "author",
        "homepage",
        "repository",
        "logo",
        "suggestedPrompts",
        "disabled",
    }
    assert set(plugin.keys()).issubset(allowed_keys)
    assert re.match(r"^[a-z0-9]+(-[a-z0-9]+)*$", plugin["name"])
    assert not plugin["name"].startswith(("antigravity", "gemini", "claude", "cursor"))
    assert (REPO_ROOT / plugin["logo"]).is_file()
    assert (REPO_ROOT / "rules" / "AGENTS.md").is_file()
    agents = list((REPO_ROOT / "agents").glob("*.md"))
    assert len(agents) == 3


def test_third_party_notices_and_licenses() -> None:
    assert (REPO_ROOT / "LICENSE").is_file()
    notices_md = (REPO_ROOT / "THIRD_PARTY_NOTICES.md").read_text(encoding="utf-8")
    assert "Remotion" in notices_md
    assert "Apache-2.0" in notices_md
    assert "MIT" in notices_md

    manifest = json.loads((CATALOG_DIR / "manifest.json").read_text(encoding="utf-8"))
    for sk in manifest["skills"]:
        if sk["source_type"] == "community":
            notice_file = SKILLS_DIR / sk["name"] / "UPSTREAM_NOTICE.txt"
            assert notice_file.is_file(), f"Missing UPSTREAM_NOTICE.txt in {sk['name']}"


def test_no_private_data_or_secrets_in_public_repo() -> None:
    user_handle = "go" + "rav"
    forbidden_patterns = [
        re.compile(rf"C:\\\\Users\\\\{user_handle}", re.I),
        re.compile(rf"C:\\Users\\{user_handle}", re.I),
        re.compile(r"ggumber78@" + r"gmail\.com", re.I),
        re.compile(r"gauravgumber\d*@" + r"gmail\.com", re.I),
        re.compile(r"goravgumberg@" + r"gmail\.com", re.I),
        re.compile(r"reverse-engineer-" + r"anything", re.I),
        re.compile(r"sk-[A-Za-z0-9]{24,}"),
        re.compile(r"AIza[0-9A-Za-z\-_]{30,}"),
    ]
    scan_exts = {".md", ".json", ".ps1", ".py", ".yml", ".yaml", ".txt", ".svg"}
    this_file = Path(__file__).resolve()
    for path in REPO_ROOT.rglob("*"):
        if ".git" in path.parts or "__pycache__" in path.parts or not path.is_file():
            continue
        if path.resolve() == this_file:
            continue
        if path.suffix.lower() not in scan_exts:
            continue
        text = path.read_text(encoding="utf-8", errors="ignore")
        for pat in forbidden_patterns:
            assert not pat.search(text), f"Sensitive or personal pattern {pat.pattern} found in {path}"


def test_github_workflow_and_docs_present() -> None:
    wf = (REPO_ROOT / ".github" / "workflows" / "validate.yml").read_text(encoding="utf-8")
    assert "validate-python-and-manifest:" in wf
    assert "validate-windows-powershell:" in wf
    assert "Test-ApSkills.ps1 -CanonicalOnly" in wf
    for doc in ["README.md", "CHANGELOG.md", "CONTRIBUTING.md", "THIRD_PARTY_NOTICES.md", "catalog/CATALOGUE.md", "catalog/EXTERNAL_SKILLS.md"]:
        assert (REPO_ROOT / doc).is_file(), f"Missing doc: {doc}"


def test_every_root_skill_md_under_20000_utf8_bytes() -> None:
    oversized = []
    for d in sorted(SKILLS_DIR.iterdir()):
        if not d.is_dir() or d.name.startswith("."):
            continue
        skill_md = d / "SKILL.md"
        byte_len = len(skill_md.read_bytes())
        if byte_len >= 20000:
            oversized.append((d.name, byte_len))
    assert oversized == [], f"Root SKILL.md exceeds 20,000 UTF-8 bytes: {oversized}"


def test_refactored_references_links_resolve() -> None:
    link_re = re.compile(r"\[[^\]]*\]\(([^)\s]+)\)")
    refactored = [
        "plan-ceo-review",
        "review",
        "plan-design-review",
        "graphify",
        "plan-devex-review",
        "office-hours",
        "plan-eng-review",
        "last30days",
        "qa",
        "marketing-psychology",
        "design-taste-frontend",
        "seo-audit",
    ]
    broken = []
    for sk in refactored:
        ref_dir = SKILLS_DIR / sk / "references"
        assert ref_dir.is_dir(), f"Expected references/ directory in {sk}"
        for md in ref_dir.glob("*.md"):
            raw = md.read_text(encoding="utf-8", errors="replace")
            no_code = re.sub(r"```.*?```", "", raw, flags=re.S)
            no_code = re.sub(r"`[^`\n]+`", "", no_code)
            for m in link_re.finditer(no_code):
                t = m.group(1).strip().split("#")[0].split("?")[0]
                if not t or t.startswith(("http://", "https://", "mailto:", "/", "<")):
                    continue
                if not (md.parent / t).resolve().exists():
                    broken.append((sk, md.name, t))
    assert broken == [], f"Broken relative reference links: {broken}"


def test_agy_plugin_validate_strict_if_installed() -> None:
    agy_bin = shutil.which("agy")
    if not agy_bin:
        return
    proc = subprocess.run(
        [agy_bin, "plugin", "validate", str(REPO_ROOT), "--strict", "--json"],
        capture_output=True,
        text=True,
        check=False,
    )
    assert proc.returncode == 0, f"agy plugin validate --strict failed:\n{proc.stdout}\n{proc.stderr}"
    data = json.loads(proc.stdout)
    assert data["findings"] == []
    assert data["components"]["skills"] == 57
