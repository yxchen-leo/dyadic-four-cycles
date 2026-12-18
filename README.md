# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Research paper and companion software · Repository v1.0.1 · 12 pages · 18 December 2026

[Read the paper](output/pdf/FourCycles.pdf) · [TeX source](paper/main.tex) · [Lean statements](lean/Challenge.lean) · [Proofs](lean/Solution.lean) · [Releases](https://github.com/yxchen-leo/dyadic-four-cycles/releases) · [BibTeX](citation.bib)

Four sites on a square must test equality across both diagonals. Each term may use a different split of the available edge widths. The two tests in the [Alpöge–Anonymous–Claude development](https://math.mit.edu/~drew/alpoge-anon-claude/) and [OpenAI's development](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) quantify over different precision and height parameters.

Theorem 1.1 identifies the dyadic lower bound with the **negation** of the crossing rule. The [Lean statement](lean/Challenge.lean) makes the direction explicit.

Theorem 2.2 uses the existing modular obstruction. Fix an integer $C\ge6$ and a real number $0\le\delta\lt\sqrt2-1$. For all sufficiently large $N$, no sum of at most $2^{\delta N}$ dyadic terms can approximate the crossing tensor $Y$ scaled by $2^{-CN}$ to entrywise error at most $2^{-2CN}$ modulo one. Each term has edge widths summing to $N$, local entries in $\lbrace -1,0,1\rbrace$, and a weight $2^{-h}$ for a nonnegative integer $h$.

For a fixed split $u+v=N$, the exact cost of representing half the crossing tensor modulo one is $2^{2\max(u,v)}$. At positive error we bound the price paid in coefficient size for saving terms. Sections 3–5 include finite bounds and placement optima.

The equivalence concerns one crossing problem. It leaves the relationship between the two complete theories open.

## What has been checked

**Lean 4.34.1** covers Theorems 1.1 and 2.2, the deduction of the dyadic lower bound from the OpenAI obstruction, and the two-fifths specialization.

The interface concerns one crossing test in the two formal developments. Explicit finite thresholds, arbitrary even cycles, optimal placements, and fixed-width height tradeoffs are paper proofs.

See the [theorem map](docs/theorem-map.md) for all 9 audited declarations, the [proof outline](docs/proof-outline.md) for the paper argument and the [verification record](verification/README.md) for the tests and their limits.

## Reproduce the checks

From a checkout with Python 3.10 or later, run

```sh
python -B scripts/verify_all.py --quick
```

This verifies the recorded digests, source inventory, finite computations and TeX archive. For the Lean rebuild, fresh kernel replay and PDF build, follow [the full instructions](docs/reproducibility.md). The automated GitHub workflow runs the quick checks only.

## Attribution and citation

The dyadic target follows the Alpöge, anonymous collaborator and Claude release as edited by Andrew V. Sutherland. The modular comparison results and the imported OAI development are due to OpenAI.

This is an author release with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
