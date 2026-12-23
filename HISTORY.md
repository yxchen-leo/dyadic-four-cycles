# Version history

## Repository revision v1.3.0 · 24 December 2026

The [fixed-width results](lean/FixedExact.lean) now distinguish the external alphabet of size $2^{u+v}$ from the more general size $2^N$ with $N\ge2\min(u,v)$. [Packing](lean/FixedPacking.lean) covers every positive integer precision in both regimes. The finite examples add 83,554 exact rational checks with independent input lengths.

For the regular polygon, [Gaussian integration](lean/PolygonWidth.lean) gives the width from the edge projections. The [placement theorem](lean/PolygonGeometry.lean) compares the normalized geometric objectives, including a six-level line beyond the threshold. The application to finite term counts uses the paper proof of the graph estimate.

The independent specification now lists 49 targets. The axiom audit covers 161 declarations. The quick check also verifies the digest of the regenerated source archive.

## Repository release v1.2.0 · 22 December 2026

The [four-terminal optimum](lean/TerminalBound.lean) and [best line placement](lean/LineGeometry.lean) now have Lean proofs. A path estimate gives an explicit odd maximizing denominator for the line, an attaining placement and a quantitative error bound.

A new [threshold theorem](lean/PolygonThreshold.lean) shows where a line first improves on the regular polygon for each step bound. At unit step the first improvement occurs at eighteen sites. The exact example and all ten decimal entries are checked.

The independent comparison grows from 15 to 42 declarations. The audit now covers 128 declarations. See the [theorem map](docs/theorem-map.md) for the limits of the formalization.

## Repository release v1.1.0 · 20 December 2026

The new [exact proof](lean/FixedExact.lean) obtains the minimum in Theorem 5.2 from a determinant and two cuts and constructs the matching sum. The [positive-error construction](lean/FixedPacking.lean) works for every positive precision and every prefix length. The positive-error lower bound still uses the written proof.

The revised paper explains the two modular tests, the geometric optimization and the local coefficients used to compare suffixes. It distinguishes the finite spectral inequality from the asymptotic input for Lean. The [proof outline](docs/proof-outline.md) matches two different target scales to the original definitions.

This edition uses Lean 4.35.0. The verification now compares 15 statements and audits 70 more declarations, with kernel replay of the exported solution. Of 119 OpenAI source files, three have [compatibility edits](verification/upstream.json). New exact calculations check the five rows of the placement table, steps at the two numerical thresholds and the cycles used for the fixed graph construction.

## Repository release v1.0.1 · 18 December 2026

State the negation in the crossing equivalence and give the integer precision, width and error conditions of the dyadic rate theorem. The manuscript and proof sources are unchanged from v1.0.0.

## 1.0.0 · 18 December 2026

First standalone edition of *Four-cycle obstructions, edge widths and the size of local coefficients*.

Explicit conversions compare two formal crossing obstructions. Modular spectral bounds yield rates for the square. A fixed width split admits an exact cost formula and a quantitative tradeoff between summand count and coefficient size.

The comparison uses [OpenAI's source tree](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) at `0a7d702ba75db81ba09de7600adeefcd637588c1` and [the readable edition](https://github.com/AndrewVSutherland/alpoge-anon-claude/tree/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14) at `91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14`. This release preserves the source revisions used to state the comparison.

The [tagged release](https://github.com/yxchen-leo/dyadic-four-cycles/releases/tag/v1.0.0) includes the PDF and a TeX archive. The [verification manifest](https://github.com/yxchen-leo/dyadic-four-cycles/blob/v1.0.0/verification/manifest.json) identifies the checked files, toolchain and scope. The release date follows the author's local calendar.
