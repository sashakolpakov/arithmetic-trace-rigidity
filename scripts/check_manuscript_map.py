#!/usr/bin/env python3
"""Check the manuscript labels and the per-module index of axiom-audited declarations."""

from collections import Counter
from pathlib import Path
import re
import sys

from check_lean_axioms import EXPECTED_DECLARATIONS
from check_lean_source import remove_comments_and_strings


ROOT = Path(__file__).resolve().parents[1]
FORMAL = ROOT / "formal"
INDEX_HEADING = "## Audited declaration index"
MODULE = re.compile(r"### (\w+\.lean)")
LABEL = re.compile(r"`((?:cor|eq|input|lem|prop|sec|thm):[\w-]+)`")


def module_declarations(path: Path) -> set[str]:
    """Read the named theorems and definitions in the project's Lean namespaces."""
    names = set()
    scope = []
    for line in remove_comments_and_strings(path.read_text()).splitlines():
        opened = re.fullmatch(r"(namespace|section)(?:\s+([\w.]+))?", line.strip())
        if opened:
            scope.append(opened[2] if opened[1] == "namespace" else "")
        elif re.fullmatch(r"end(?:\s+[\w.]+)?", line.strip()) and scope:
            scope.pop()
        else:
            declaration = re.match(r"(?:noncomputable )?(?:def|theorem|lemma)\s+([\w.]+)", line)
            if declaration:
                name = ".".join(part for part in [*scope, declaration[1]] if part)
                names.add(name.removeprefix("TraceSparsity."))
    return names


def main() -> int:
    manuscript = (ROOT / "manuscripts/compact-trace-rigidity.tex").read_text()
    manuscript = re.sub(r"(?<!\\)%[^\n]*", "", manuscript)
    labels = set(re.findall(r"\\label\{([^}]+)\}", manuscript))
    mapping = (FORMAL / "MANUSCRIPT_MAP.md").read_text()
    failures = []
    for label in sorted(set(LABEL.findall(mapping)) - labels):
        failures.append(f"Unknown manuscript label {label}")
    before, heading, index = mapping.partition(INDEX_HEADING + "\n")
    if not heading:
        failures.append(f"Missing {INDEX_HEADING}")
    names = Counter()
    owner = ""
    declarations = set()
    for line_number, line in enumerate(index.splitlines(), before.count("\n") + 2):
        if line.startswith("### "):
            module = MODULE.fullmatch(line)
            if not module:
                failures.append(f"Invalid module heading at line {line_number}")
                declarations = set()
                continue
            owner = module[1]
            if f"{line}\n\n[Lean source](TraceSparsity/{owner})" not in index:
                failures.append(f"Missing Lean source link for {owner}")
            path = FORMAL / "TraceSparsity" / owner
            declarations = module_declarations(path) if path.is_file() else set()
            if not path.is_file():
                failures.append(f"Missing module {owner}")
        elif line.startswith("| `"):
            cells = [cell.strip() for cell in line.strip("|").split("|")]
            if len(cells) != 3 or not LABEL.fullmatch(cells[1]) or not cells[2]:
                failures.append(f"Expected declarations, manuscript label and role at line {line_number}")
                continue
            for reference in cells[0].split(", "):
                match = re.fullmatch(r"`([\w.]+)`", reference)
                if not match:
                    failures.append(f"Invalid declaration at line {line_number}: {reference}")
                    continue
                name = match[1]
                names[name] += 1
                if name not in declarations:
                    failures.append(f"{owner} does not declare {name} (line {line_number})")
    for name in sorted(set(names) | EXPECTED_DECLARATIONS):
        expected = int(name in EXPECTED_DECLARATIONS)
        if names[name] != expected:
            failures.append(f"{name}: expected {expected} index entries, found {names[name]}")
    if failures:
        print("\n".join(failures), file=sys.stderr)
        return 1
    print(f"Manuscript map: {len(names)} audited declarations and all cited labels verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
