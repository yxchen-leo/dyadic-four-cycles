# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Research paper and companion software · Version 1.1.0 · 16 pages · 20 December 2026

[Read the paper](output/pdf/FourCycles.pdf) · [TeX source](paper/main.tex) · [Lean statements](lean/Challenge.lean) · [Proofs](lean/Solution.lean) · [Releases](https://github.com/yxchen-leo/dyadic-four-cycles/releases) · [BibTeX](citation.bib)

Four sites on a square must test equality across both diagonals. Each term may use a different split of the available edge widths. The two tests in the [Alpöge–Anonymous–Claude development](https://math.mit.edu/~drew/alpoge-anon-claude/) and [OpenAI's development](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) quantify over different precision and height parameters.

Theorem 1.1 identifies the dyadic lower bound with the **negation** of the crossing rule. The [Lean statement](lean/Challenge.lean) makes the direction explicit.

Theorem 2.2 uses the existing modular obstruction. Fix an integer $C\ge6$ and a real number $0\le\delta\lt\sqrt2-1$. For all sufficiently large $N$, no sum of at most $2^{\delta N}$ dyadic terms can approximate the crossing tensor $Y$ scaled by $2^{-CN}$ to entrywise error at most $2^{-2CN}$ modulo one. Each term has opposite sides of equal width, with the two widths summing to $N$, local entries in $\lbrace -1,0,1\rbrace$, and a weight $2^{-h}$ for a nonnegative integer $h$.

For a **fixed split** $u+v=N$, the exact minimum number of terms representing $Y/2$ modulo one is $2^{2\max(u,v)}$, even with unrestricted real coefficients. With $d=2\max(u,v)$, Theorem 5.2 gives an approximation at precision $2^{-P}$ using $2^f$ terms and entries of absolute value at most

$$
2^{P(2^{d-f}-1)} \qquad (0\le f\le d).
$$

For instance, take $N$ even and $u=v=N/2$. At error $2^{-2N}$ one term is enough with a sufficiently large coefficient budget. At zero error at least $2^N$ terms are necessary.

## Which question is answered?

The [MathOverflow question](https://mathoverflow.net/questions/519718) asks how two Diophantine arguments are related. Here we identify a common four-cycle obstruction. The equivalence in Theorem 1.1 is local to that problem. The wider comparison remains outside the paper.

The [two predicate definitions](docs/proof-outline.md) in the readable edition also distinguish a variable target $2^{-CN}Y$ from the fixed target $Y/2$. Theorem 2.2(2) in Lean uses the variable target. Both finite tests in Corollary 3.2 use a written proof with $N\ge200$.

## Proof coverage

Theorem 1.1 and all three parts of Theorem 2.2 have Lean proofs. For Theorem 5.2 Lean proves the exact minimum for unrestricted real entries, its attainment with binary arrays and one half per term, and the positive-error construction for every positive precision. It also proves the dyadic lower bound from the existing OpenAI obstruction.

The finite spectral estimate, Lemma 2.1, Sections 3 and 4, Proposition 5.1, the positive-error lower bound in Theorem 5.2(1), Corollary 5.3 and Theorem 5.4 use paper proofs. The formal rate proof uses an asymptotic obstruction with a sum of absolute errors. The comparison concerns one crossing problem in the two developments.

The [theorem map](docs/theorem-map.md) locates 15 independently stated comparisons and 70 additional declarations. See [the Lean project](lean/README.md), [finite tests](computations/README.md) and [verification record](verification/README.md).

## Reproduce the checks

Run the quick checks with Python 3.10 or later from the repository root.

~~~sh
python -B scripts/verify_all.py --quick
~~~

This checks recorded digests, the source inventory, finite tests and the TeX archive. The [workflow](.github/workflows/verify.yml) rebuilds the paper and archive, compiles the Lean project, compares the statements and replays the exported proofs. See [reproduction instructions](docs/reproducibility.md) for the commands and the optional Linux comparison.

## Attribution and citation

The dyadic target follows the Alpöge, anonymous collaborator and Claude release as edited by Andrew V. Sutherland. The modular comparison results and the imported OAI development are due to OpenAI.

This is an author release with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
