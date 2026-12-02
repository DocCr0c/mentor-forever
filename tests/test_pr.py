#!/usr/bin/env python3
"""Checks that a pull request description follows the fixed layout of the PR template (rule V5).

Usage:
  python3 tests/test_pr.py --text FILE     checks a PR description before sending it ("-" reads stdin)
  python3 tests/test_pr.py                 checks the template itself (also part of tests/run.py)

The template .github/pull_request_template.md is the only place that defines the sections: every
"## " heading in it is mandatory, in the same order. This file only adds what a filled-in section
must contain.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
TEMPLATE = ROOT / ".github" / "pull_request_template.md"
GUIDELINES = ROOT / "docs" / "coding-guidelines.md"
LICENSE_LINE = "By submitting this PR I agree to license my contribution under the GPLv3."

FAILS = []
COUNT = 0


def check(cond, msg):
    global COUNT
    COUNT += 1
    if not cond:
        FAILS.append(msg)
        print("  FAIL", msg)


def strip_comments(text):
    return re.sub(r"<!--.*?-->", "", text, flags=re.S)


def headings(text):
    """The "## " headings of a text, comments removed, in order."""
    return [line[3:].strip() for line in strip_comments(text).splitlines() if line.startswith("## ")]


def sections(text):
    """Maps each "## " heading to the text below it, up to the next heading, comments removed."""
    out, current = {}, None
    for line in strip_comments(text).splitlines():
        if line.startswith("## "):
            current = line[3:].strip()
            out[current] = []
        elif current is not None:
            out[current].append(line)
    return {k: "\n".join(v).strip() for k, v in out.items()}


def ticked(body):
    return re.findall(r"^\s*- \[[xX]\] (.+)$", body, flags=re.M)


def unticked(body):
    return re.findall(r"^\s*- \[ \] (.+)$", body, flags=re.M)


def key(required, start):
    """The heading in the template whose English part starts with `start`."""
    return next((h for h in required if h.startswith(start)), start)


def check_description(text, template=None):
    """Returns the list of problems of a PR description. Empty list: the description follows the layout."""
    required = headings(template if template is not None else TEMPLATE.read_text(encoding="utf-8"))
    problems = []
    found = headings(text)
    missing = [h for h in required if h not in found]
    if missing:
        problems.append("missing sections: " + "; ".join("## " + h for h in missing))
    order = [h for h in found if h in required]
    if not missing and order != required:
        problems.append("sections are not in the order of the template")
    body = sections(text)

    def filled(start):
        h = key(required, start)
        if h in body and not body[h]:
            problems.append("section '## %s' is empty" % h)

    for start in ("Summary", "Linked issue", "Changes", "Rule proposals"):
        filled(start)
    kind = body.get(key(required, "Type"), "")
    if key(required, "Type") in body and not ticked(kind):
        problems.append("tick at least one type under '## %s'" % key(required, "Type"))
    testing = body.get(key(required, "Testing"), "")
    if key(required, "Testing") in body and not any("tests/run.py" in t for t in ticked(testing)):
        problems.append("tick that `python3 tests/run.py` passes (rule Q1)")
    checklist = body.get(key(required, "Checklist"), "")
    for item in unticked(checklist):
        problems.append("checklist item not ticked: " + item.split(" / ")[0][:80])
    rules = body.get(key(required, "Rule proposals"), "")
    first = next((line.strip() for line in rules.splitlines() if line.strip()), "")
    if any("Rule change" in t for t in ticked(kind)) and first.lower().startswith("none"):
        problems.append("type 'Rule change' is ticked, but '## Rule proposals' says none")
    if LICENSE_LINE not in text:
        problems.append("the GPLv3 sentence at the end is missing")
    return problems


def main_part(chk=None):
    """Entry point for tests/run.py: checks the template and the checker itself."""
    global check
    if chk is not None:
        check = chk  # noqa: F811
    print("Pull request template (rule V5)")
    template = TEMPLATE.read_text(encoding="utf-8")
    required = headings(template)
    for start in ("Summary", "Type", "Linked issue", "Changes", "Testing", "Checklist", "Rule proposals"):
        check(any(h.startswith(start + " / ") for h in required), "template has the section '%s / …'" % start)
    check(LICENSE_LINE in template, "template ends with the GPLv3 sentence")
    # Rule IDs named in the template must exist in the coding guidelines.
    known = set(re.findall(r"^\| ([A-Z]\d+) \|", GUIDELINES.read_text(encoding="utf-8"), flags=re.M))
    named = set(re.findall(r"(?<![\w/#])([A-Z]\d)(?![\w])", template))
    check(named and named <= known, "rule IDs in the template exist: %s" % sorted(named - known))
    # The empty template must fail, a filled-in one must pass.
    check(check_description(template), "the unfilled template does not pass")
    filled = template.replace("- [ ] ", "- [x] ").replace("- [x] Rule change", "- [ ] Rule change")
    filled = re.sub(r"(## Summary / Zusammenfassung\n)", r"\1Fixes the trainer list. / Behebt die Lehrerliste.\n",
                    filled)
    filled = re.sub(r"(## Linked issue / Verknüpftes Issue\n)", r"\1Closes #1\n", filled)
    filled = re.sub(r"(## Changes / Änderungen\n)", r"\1- Trainer list sorted (W1)\n", filled)
    problems = check_description(filled)
    check(not problems, "a filled-in template passes: %s" % "; ".join(problems))
    renamed = filled.replace("## Testing / Tests", "## Tests")
    check(any("missing sections" in p for p in check_description(renamed)), "a renamed heading is found")
    rule = filled.replace("- [ ] Rule change", "- [x] Rule change")
    check(any("Rule change" in p for p in check_description(rule)), "rule change without a proposal is found")


def main():
    args = sys.argv[1:]
    if args[:1] == ["--text"]:
        if len(args) != 2:
            raise SystemExit("Usage: python3 tests/test_pr.py --text FILE")
        text = sys.stdin.read() if args[1] == "-" else pathlib.Path(args[1]).read_text(encoding="utf-8")
        problems = check_description(text)
        for p in problems:
            print("  -", p)
        if problems:
            print("The description does not follow the template (.github/pull_request_template.md).")
            sys.exit(1)
        print("The description follows the template.")
        return
    main_part()
    print()
    if FAILS:
        print("%d of %d checks failed." % (len(FAILS), COUNT))
        sys.exit(1)
    print("All %d checks passed." % COUNT)


if __name__ == "__main__":
    main()
