# Verification record

Version 1.2.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 152 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 128 declarations, each using only `Classical.choice`, `Quot.sound` and `propext` |
| Independent comparison | `Lake.Check` matched the 42 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Finite examples](computations.log) | The recorded output agrees with the new run |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 18 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 42 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The release attachment `paper-source.zip` contains the TeX sources for the article. Its digest is `3c7b46bd5a290469dfef688973b84694962dd51c72136d1fa3f68996e2ed601e`.

Running `python scripts/package_arxiv.py --test` also includes the Lean library, verification scripts and programs for the examples. The resulting `FourCycles-arXiv.zip` has 181 files. Its SHA-256 is `6b511cf9eb8f70a31f1749aa495c5d4ac1d89a9f2e90be1bfac38ee4cd9fd469`.
