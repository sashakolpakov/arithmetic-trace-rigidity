# Pre-release candidate manifest

Candidate name: **Arithmetic Trace Rigidity**<br>
Repository slug: `arithmetic-trace-rigidity`<br>
Repository URL: <https://github.com/sashakolpakov/arithmetic-trace-rigidity><br>
Documentation URL: <https://sashakolpakov.github.io/arithmetic-trace-rigidity/><br>
Candidate revision: 4 December 2026 (Toronto)

This manifest describes the audited revision of the public pre-release
candidate. It records the artifacts built from this source tree; no archival tag
is claimed.

## Manuscript artifacts

| Artifact | Pages | SHA-256 | Provenance |
|---|---:|---|---|
| `manuscripts/compact-trace-rigidity.pdf` | 34 | `83464f2abe81d0630c1788defebe43ac93c791b7624ba02a6ea3870e63101cda` | Rebuilt from the joint manuscript of Nikolay Bogachev and Alexander Kolpakov |
| `manuscripts/trace-gap-companion.pdf` | 131 | `204a1b2ad3af50789fd7658f45bc5d2f24be123d0acb0c5f686d750df3ca95b1` | Reproducibly built from the adjacent TeX source; unattributed working paper |
| `manuscripts/positive-trace-gap.pdf` | 21 | `dac7b55883abb04f11d68a58ecbf91130dec2529878a2cf65ee7e2978405a88a` | Reproducibly built from Nikolay Bogachev's adjacent TeX source |

The repository fixes `SOURCE_DATE_EPOCH=1790035200`, `FORCE_SOURCE_DATE=1`,
and `TZ=UTC` through `.latexmkrc` and the root Makefile.  Isolated clean builds
of all three TeX sources, under different temporary absolute paths, reproduce the
recorded PDF digests with the recorded TeX toolchain.  The root
verification target checks these hashes by rebuilding in a temporary tree.
All three sources resolve citations through the sole 81-entry database
`manuscripts/biblio.bib`.

## Toolchain

- Lean 4.32.2, commit `f3b06c705e6c85f5314019d5d3baab0fec5b580c`
- Lake 5.0.0 (`f3b06c7`)
- Latexmk 4.87
- pdfTeX 3.141592653-2.6-1.40.29 (TeX Live 2026/Homebrew)
- Ghostscript 10.07.0 (PDF page-count verification only)
- Python 3.12 or later for the complete verification command; the standalone repository scripts
  support Python 3.10 or later
- ripgrep for the repository verification scripts
- Sphinx 9.1.0 and Furo 2025.12.19 for the mathematical documentation
- Project Lean sources comprise the entry point, numerical audits, the two congruence counts and conditional arithmeticity deductions

The repository pins its Lean toolchain in `formal/lean-toolchain` and its Lake
dependency revisions in `formal/lake-manifest.json`.

## Verification result

Run the local release checks with `make verify`. They force all three
LaTeX builds, scan their final logs, check the common bibliography, rebuild
the PDFs in a different directory, compare the page counts and hashes,
build the strict Sphinx site and resolve relative Markdown links. The Lean
checks build the pinned project, scan its sources and audit the axioms
printed by the public entry point. See the December round in the
[audit log](../audit/AUDIT_LOG.md) for this candidate and the
[Hexagon review sheet](HEXAGON_REVIEW.md) for deposit status.

The October audit included consistency and sharpness examples for the
ordered coefficient bound and direct inspection of edited manuscript
pages. The September fresh-clone test reconstructed the dependency cache.
Both earlier runs are recorded with their original scope in the audit log.

The initial public release and documentation deployment were verified on
25 September 2026, as recorded in Round 10 of `AUDIT_LOG.md`. These local
build results do not verify a later documentation deployment.
