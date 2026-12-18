# Verification record

Repository release v1.0.1 updates the documentation. The logs describe the unchanged paper, computation and Lean sources of version 1.0.0. The [manifest](manifest.json) gives the pinned versions and scope. [SHA256SUMS](SHA256SUMS) covers the released files except itself. Generated caches and build outputs under `build/` are excluded. The [provenance report](provenance.json) records the comparisons to pinned external sources.

| Record | What was run |
|---|---|
| [Lean](lean.log) | Source rebuild, 9 axiom lists, 3 theorem type comparisons and fresh replay |
| [Paper](paper.log) | Tectonic build, final diagnostics, page count and file digest |
| [Computations](computations.log) | A fresh computation and comparison with the included expected output |

The interface concerns one crossing test in the two formal developments. Explicit finite thresholds, arbitrary even cycles, optimal placements, and fixed-width height tradeoffs are paper proofs.

The logs record the local checks. They convey no independent certification. See [reproduction instructions](../docs/reproducibility.md) for the procedure and [theorem map](../docs/theorem-map.md) for a declaration-level account.
