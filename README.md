# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Research paper and companion software · Version 1.3.0 · 18 pages · 24 December 2026

[Read the paper](output/pdf/FourCycles.pdf) · [TeX source](paper/main.tex) · [Lean statements](lean/Challenge.lean) · [Proofs](lean/Solution.lean) · [Releases](https://github.com/yxchen-leo/dyadic-four-cycles/releases) · [BibTeX](citation.bib) · [Palomar v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-24-000315&version=1)

Four sites on a square must test equality across both diagonals. Each term may use a different split of the available edge widths. The two tests in the [Alpöge–Anonymous–Claude development](https://math.mit.edu/~drew/alpoge-anon-claude/) and [OpenAI's development](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) quantify over different precision and height parameters.

Theorem 1.1 identifies the dyadic lower bound with the **negation** of the crossing rule. The [Lean statement](lean/Challenge.lean) makes the direction explicit.

## Which approximations does Theorem 2.2 exclude?

Let $Y$ be the indicator that the labels on each pair of opposite sites agree. At each site there are $2^N$ possible labels. Fix a real $0\le\delta\lt\sqrt{2}-1$. In each row, fix the integer parameters before choosing $N$. For all sufficiently large $N$ (depending on $\delta$ and these parameters), **no** sum of $J\le 2^{\delta N}$ four-cycle terms satisfies the indicated error bound at every entry. The widths $u_j,v_j$ can vary with the term. Error at most $\varepsilon$ modulo $M$ means that, at each entry, the difference between the target and the sum lies within $\varepsilon$ of some integer multiple of $M$. That integer may depend on the entry.

| Local arrays and weights | Fixed integers | Widths per term | Target | Modulus | Entrywise error at most |
| --- | --- | --- | --- | --- | --- |
| [Integer arrays](lean/Challenge.lean#L201) with weights $2^{e_j}$, $e_j\in\mathbb Z$, $e_j\ge -KN$ | $K\ge0$, $v_0\ge1$ | $u_j+v_j\le N$ | $Y$ | $2^{v_0 N}$ | $2^{-5N}$ |
| [Sign tables](lean/Challenge.lean#L124) with entries in $\lbrace-1,0,1\rbrace$ and weights $2^{-h_j}$ for integers $h_j\ge0$ | $C\ge6$ | $u_j+v_j=N$ | $2^{-CN}Y$ | $1$ | $2^{-2CN}$ |
| [Real arrays](lean/Challenge.lean#L229) with every entry of absolute value at most $2^{BN}$ | $B\ge0$, $C\ge1$ | $u_j+v_j\le N$ | $2^{-CN}Y$ | $1$ | $2^{-(C+6)N}$ |

The integer case allows arbitrarily large entries and has no upper bound on $e_j$. The integer $v_0$ controls the modulus independently of the internal width $v_j$. In the real case any scalar is absorbed into a local array subject to the same entry bound. The [integer](lean/DiamondBound.lean#L50), [sign](lean/Solution.lean#L22) and [real](lean/RealCycleBound.lean#L44) results use the existing modular obstruction.

## How many terms does a fixed split require?

For a **fixed split** $u+v=N$, the external alphabet at each site has size $2^{u+v}$. The two pairs of opposite internal edges have widths $u$ and $v$. The exact minimum number of terms representing $Y/2$ modulo one is $2^{2\max(u,v)}$, even with unrestricted real coefficients. With $d=2\max(u,v)$, Theorem 5.2 gives an approximation at precision $2^{-P}$ using $2^f$ terms and entries of absolute value at most

$$
2^{P(2^{d-f}-1)} \qquad (0\le f\le d).
$$

Both results extend to an [independent external alphabet](lean/FixedExact.lean) of size $2^N$ when $N\ge2\min(u,v)$. Put $d=2(N-\min(u,v))$. The exact minimum is $2^d$, and the [same entry bound](lean/FixedPacking.lean) works for every integer $P\ge1$ and $0\le f\le d$. For $N>u+v$, the old count $2^{2\max(u,v)}$ is too small. The positive-error lower bound in Theorem 5.2(1) uses the original split $N=u+v$ and $P\ge N+d$.

For instance, take $N$ even and $u=v=N/2$. At error $2^{-2N}$ one term is enough with a sufficiently large coefficient budget. At zero error at least $2^N$ terms are necessary.

## When does a line beat a regular polygon?

With $2m$ sites and circular steps up to $r$, compare the leading coefficients of the term bound. For $r=1$, a line first wins at **18 sites**. Its coefficient is $24/5$, compared with about $4.7588$ for the regular polygon.

For every integer $r\ge1$, [Theorem 4.3](lean/PolygonThreshold.lean) gives a unique threshold $8r\lt M_r\le9r$. The polygon beats every line for $r\lt m\lt M_r$. From $M_r$ on, a line with six equally spaced levels already beats the polygon. Both coefficients are zero when $m=r\ge2$.

For $m\ge2$ the [projection identity and Gaussian integral](lean/PolygonWidth.lean) give width $2m\sin(\pi/(2m))$ for the regular unit $2m$-gon. Its largest chord of step at most $r\le m$ has length $2\sin(r\pi/(2m))$. The [geometric comparison](lean/PolygonGeometry.lean) proves that the normalized polygon objective equals the sine quotient and compares it with realized line placements. This threshold concerns the leading coefficient of the wire bound. The finite term-count estimate still uses the argument in Section 3.

The [line optimum](lean/LineGeometry.lean) covers all nonconstant placements, including repeated positions. The comparison fixes a common wire cost bound for each term.

## How large can the four-site bound be?

Take any nonempty set $I\subseteq[0,1]$ of admissible split proportions. For four sites in cyclic order, let $D$ be the sum of the diagonal lengths and let $A$ and $B'$ be the sums for the two pairs of opposite sides. Write $F=\sup_{\rho\in I}(\rho A+(1-\rho)B')$ and let $\Delta>0$ be the Gaussian width, normalized so that a segment has width equal to its length.

[Theorem 4.1](lean/TerminalBound.lean) gives the sharp bound in every finite-dimensional Euclidean space

$$
\frac{D-F}{\Delta}\le \max\lbrace\sqrt{2}-1,\ 2\inf I,\ 2(1-\sup I)\rbrace.
$$

A square and two collinear placements realize the three values on the right. Thus a planar placement whose two demand segments meet always attains the maximum, even when $I$ omits one or both endpoints.

## Which question is answered?

The [MathOverflow question](https://mathoverflow.net/questions/519718) asks how two Diophantine arguments are related. Here we identify a common four-cycle obstruction. The equivalence in Theorem 1.1 is local to that problem. The wider comparison remains outside the paper.

The [two predicate definitions](docs/proof-outline.md) in the readable edition also distinguish a variable target $2^{-CN}Y$ from the fixed target $Y/2$. Theorem 2.2(2) in Lean uses the variable target. Both finite tests in Corollary 3.2 use a written proof with $N\ge200$.

## Proof coverage

[Palomar v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-24-000315&version=1). The [registered list](https://github.com/yxchen-leo/dyadic-four-cycles/blob/6b8000d34776e069db02e704ecd5b014b7123611/lean/comparator.json) at commit [`6b8000d3`](https://github.com/yxchen-leo/dyadic-four-cycles/tree/6b8000d34776e069db02e704ecd5b014b7123611/lean) contains all [49 comparison targets](lean/comparator.json). The source records the hypotheses for each choice of approximation in Theorem 2.2. The theorem map gives the scope of the separate estimates in the manuscript. Palomar assigns a high trust rating and notes that the 626-line challenge exceeds its preferred size for an audit. The review reports no findings.

Lean proves Theorems 1.1 and 2.2, the regular polygon geometry in Section 3, and all three placement theorems in Section 4. Theorem 5.2 uses external alphabet size 2^(u+v). Its exact minimum and positive-error construction extend to 2^N with N ≥ 2 min(u,v), for every positive integer precision. The dyadic rate proof uses the existing OpenAI obstruction.

The finite spectral estimate, Lemma 2.1, the graph estimates of Theorem 3.1 and Corollary 3.2, Proposition 5.1, Theorem 5.2(1) at positive error, Corollary 5.3 and Theorem 5.4 have paper proofs. The formal rate argument uses an asymptotic obstruction with a sum of absolute errors. The placement comparison uses the Gaussian width and realized maximal step cost. Applying the resulting coefficients to term counts requires the graph bound in Section 3.

The [theorem map](docs/theorem-map.md) locates 49 independently stated comparisons and 112 additional declarations. See [the Lean project](lean/README.md), [finite tests](computations/README.md) and [verification record](verification/README.md).

## Reproduce the checks

Run the quick checks with Python 3.10 or later from the repository root.

~~~sh
python -B scripts/verify_all.py --quick
~~~

This checks recorded digests, the source inventory, finite tests and the TeX archive. The [workflow](.github/workflows/verify.yml) rebuilds the paper and archive, compiles the Lean project, compares the statements and replays the exported proofs. See [reproduction instructions](docs/reproducibility.md) for the commands and the optional Linux comparison.

## Attribution and citation

The dyadic target follows the Alpöge, anonymous collaborator and Claude release as edited by Andrew V. Sutherland. The modular comparison results and the imported OAI development are due to OpenAI.

This is an author revision with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
