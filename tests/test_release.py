#!/usr/bin/env python3
"""Checks what a release needs (rule V6) and the release setup itself.

Usage:
  python3 tests/test_release.py                 checks CHANGELOG, release notes, .pkgmeta and workflow (also in run.py)
  python3 tests/test_release.py --tag v1.2.3    additionally checks that the tag matches every TOC version;
                                                the release workflow runs this before anything is uploaded

The CHANGELOG follows Keep a Changelog: "## [Unreleased]" on top, then "## [X.Y.Z] - YYYY-MM-DD", newest first,
groups Added/Changed/Removed/Fixed, and a "### Deutsch" part per version.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import release_notes  # noqa: E402

ADDON = ROOT / "addon"
WORKFLOW = ROOT / ".github" / "workflows" / "release.yml"
GROUPS = {"Added", "Changed", "Removed", "Fixed", "Deutsch"}
DE_GROUPS = {"Neu", "Geändert", "Entfernt", "Behoben"}

FAILS = []
COUNT = 0


def check(cond, msg):
    global COUNT
    COUNT += 1
    if not cond:
        FAILS.append(msg)
        print("  FAIL", msg)


def toc_versions():
    out = {}
    for toc in sorted(ADDON.glob("*/*.toc")):
        m = re.search(r"^## Version:\s*(\S+)", toc.read_text(encoding="utf-8"), flags=re.M)
        out[toc.relative_to(ROOT).as_posix()] = m.group(1) if m else None
    return out


def core_version():
    return toc_versions().get("addon/MentorForever/MentorForever.toc")


def check_changelog(text):
    """Problems in the CHANGELOG layout (list of strings)."""
    problems = []
    body = re.sub(r"<!--.*?-->", "", text, flags=re.S)
    level2 = re.findall(r"^## (.+)$", body, flags=re.M)
    if not level2 or level2[0] != "[Unreleased]":
        problems.append("the first section must be '## [Unreleased]'")
    secs = release_notes.sections(text)
    if len(secs) != len(level2) - 1:
        bad = [h for h in level2[1:] if not re.fullmatch(r"\[\d+\.\d+\.\d+\] - \d{4}-\d{2}-\d{2}", h)]
        problems.append("headings not in the form '## [X.Y.Z] - YYYY-MM-DD': %s" % bad)
    keys = [release_notes.key(v) for v, _, _ in secs]
    if keys != sorted(keys, reverse=True) or len(set(keys)) != len(keys):
        problems.append("versions must be unique and newest first")
    for v, _, b in secs:
        groups = re.findall(r"^### (.+)$", b, flags=re.M)
        if not set(groups) <= GROUPS:
            problems.append("%s: unknown groups %s" % (v, sorted(set(groups) - GROUPS)))
        if "Deutsch" not in groups:
            problems.append("%s: no '### Deutsch' part" % v)
        else:
            de = b[b.index("### Deutsch"):]
            de_groups = set(re.findall(r"^#### (.+)$", de, flags=re.M))
            if not de_groups <= DE_GROUPS:
                problems.append("%s: unknown German groups %s" % (v, sorted(de_groups - DE_GROUPS)))
        if not re.search(r"^- ", b, flags=re.M):
            problems.append("%s: no entries" % v)
    return problems


def check_tag(tag):
    """Problems with a release tag (list of strings)."""
    m = re.fullmatch(r"v(\d+\.\d+\.\d+)", tag or "")
    if not m:
        return ["tag %r is not in the form vX.Y.Z" % tag]
    problems = []
    for where, v in toc_versions().items():
        if v != m.group(1):
            problems.append("%s says version %s, tag is %s" % (where, v, tag))
    if release_notes.notes(m.group(1)) is None:
        problems.append("CHANGELOG has no section '## [%s] - YYYY-MM-DD'" % m.group(1))
    return problems


def main_part(chk=None):
    """Entry point for tests/run.py."""
    global check
    if chk is not None:
        check = chk  # noqa: F811
    print("Release (rule V6)")
    text = release_notes.CHANGELOG.read_text(encoding="utf-8")
    problems = check_changelog(text)
    check(not problems, "CHANGELOG layout: %s" % "; ".join(problems))
    version = core_version()
    check(release_notes.notes(version) is not None, "CHANGELOG has a section for the TOC version %s" % version)
    check(not check_tag("v%s" % version), "tag v%s would pass: %s" % (version, check_tag("v%s" % version)))
    # The checker finds mistakes.
    check(check_tag("1.2.3") and check_tag("v0.0.1"), "a malformed or wrong tag is refused")
    broken = re.sub(r"^## \[Unreleased\]$", "## Unreleased", text, count=1, flags=re.M)
    check(check_changelog(broken), "a missing '## [Unreleased]' is found")
    old = re.sub(r"^## \[(\d+\.\d+\.\d+)\] - (\S+)$", r"## \1 (\2)", text, count=1, flags=re.M)
    check(check_changelog(old), "an old-style heading is found")
    # Release notes: one version alone, or everything since the previous release.
    one = release_notes.notes(version) or ""
    check(one.startswith("# Mentor Forever %s" % version) and "\n### Deutsch" not in one, "notes shift headings down")
    sample = ("## [Unreleased]\n\n## [1.1.0] - 2026-01-02\n\n### Added\n\n- b\n\n### Deutsch\n\n#### Neu\n\n- b\n\n"
              "## [1.0.1] - 2026-01-01\n\n### Fixed\n\n- a\n\n### Deutsch\n\n#### Behoben\n\n- a\n\n"
              "## [1.0.0] - 2025-12-31\n\n### Added\n\n- z\n\n### Deutsch\n\n#### Neu\n\n- z\n")
    since = release_notes.notes("1.1.0", "1.0.0", sample) or ""
    check("## 1.1.0" in since and "## 1.0.1" in since and "## 1.0.0" not in since, "--since covers the right versions")
    check(release_notes.notes("9.9.9", None, sample) is None, "an unknown version gives no notes")
    # Packager and workflow (rules Q1, V6).
    pkgmeta = (ROOT / ".pkgmeta").read_text(encoding="utf-8")
    check("filename: release/notes.md" in pkgmeta and "  - release\n" in pkgmeta,
          ".pkgmeta: release notes as manual changelog, release/ not packaged")
    check("release/notes.md" in (ROOT / ".gitignore").read_text(encoding="utf-8"), "release/notes.md is not committed")
    flows = sorted(p.name for p in (ROOT / ".github" / "workflows").glob("*"))
    check(flows == ["release.yml"], "Q1: release.yml is the only workflow (found %s)" % flows)
    wf = WORKFLOW.read_text(encoding="utf-8")
    code = "\n".join(ln for ln in wf.splitlines() if not ln.lstrip().startswith("#"))
    check("pull_request" not in code, "Q1: no pull request triggers, so outside code never runs with secrets")
    check(re.findall(r"uses: \S+@[0-9a-f]{40} ", wf) and not re.findall(r"uses: \S+@(?![0-9a-f]{40} )", wf),
          "actions are pinned to a commit")
    dry = wf[wf.index("  dry-build:"):wf.index("  release:")]
    check("secrets." not in dry and "-d" in dry, "the dry build uploads nothing and gets no secrets")
    check("github.repository == 'DocCr0c/mentor-forever'" in wf, "uploads only run in the main repository")
    for name in ("logo-400.png", "README.md", "curseforge-description.md"):
        check((ROOT / "release" / name).exists(), "release/%s exists" % name)


def main():
    args = sys.argv[1:]
    if args[:1] == ["--tag"]:
        if len(args) != 2:
            raise SystemExit("Usage: python3 tests/test_release.py --tag vX.Y.Z")
        problems = check_tag(args[1]) + check_changelog(release_notes.CHANGELOG.read_text(encoding="utf-8"))
        for p in problems:
            print("  -", p)
        if problems:
            sys.exit("Tag %s cannot be released (rule V6)." % args[1])
        print("Tag %s matches the TOCs and the CHANGELOG." % args[1])
        return
    main_part()
    print()
    if FAILS:
        print("%d of %d checks failed." % (len(FAILS), COUNT))
        sys.exit(1)
    print("All %d checks passed." % COUNT)


if __name__ == "__main__":
    main()
