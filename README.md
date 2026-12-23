# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Lean 4.35.0 · [Revision v1.3.0](https://github.com/yxchen-leo/dyadic-four-cycles/tree/d6953eec4c058f915b07c3aec7b80609cb263ee0) · [Manuscript](https://github.com/yxchen-leo/dyadic-four-cycles/blob/d6953eec4c058f915b07c3aec7b80609cb263ee0/output/pdf/FourCycles.pdf) · [Complete development](https://github.com/yxchen-leo/dyadic-four-cycles/tree/d6953eec4c058f915b07c3aec7b80609cb263ee0)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/dyadic-four-cycles/blob/d6953eec4c058f915b07c3aec7b80609cb263ee0/docs/theorem-map.md)

Four sites on a square must test equality across both diagonals. Each term may use a different split of the available edge widths. The two tests in the [Alpöge–Anonymous–Claude development](https://math.mit.edu/~drew/alpoge-anon-claude/) and [OpenAI's development](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI) quantify over different precision and height parameters.

Theorem 1.1 identifies the dyadic lower bound with the **negation** of the crossing rule. The [Lean statement](lean/Challenge.lean) makes the direction explicit.

Theorem 2.2 uses the existing modular obstruction. Fix an integer $C\ge6$ and a real number $0\le\delta\lt\sqrt2-1$. For all sufficiently large $N$, no sum of at most $2^{\delta N}$ dyadic terms can approximate the crossing tensor $Y$ scaled by $2^{-CN}$ to entrywise error at most $2^{-2CN}$ modulo one. Each term has opposite sides of equal width, with the two widths summing to $N$, local entries in $\lbrace -1,0,1\rbrace$, and a weight $2^{-h}$ for a nonnegative integer $h$.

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

The [line optimum](lean/LineGeometry.lean) covers all nonconstant placements, including repeated positions. The [four-site optimum](lean/TerminalBound.lean) allows any finite Euclidean dimension and any nonempty set of split proportions. The comparison fixes a common wire cost bound for each term.

## Which question is answered?

The [MathOverflow question](https://mathoverflow.net/questions/519718) asks how two Diophantine arguments are related. Here we identify a common four-cycle obstruction. The equivalence in Theorem 1.1 is local to that problem. The wider comparison remains outside the paper.

The [two predicate definitions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/d6953eec4c058f915b07c3aec7b80609cb263ee0/docs/proof-outline.md) in the readable edition also distinguish a variable target $2^{-CN}Y$ from the fixed target $Y/2$. Theorem 2.2(2) in Lean uses the variable target. Both finite tests in Corollary 3.2 use a written proof with $N\ge200$.

## Proof coverage

Lean proves Theorems 1.1 and 2.2, the regular polygon geometry in Section 3, and all three placement theorems in Section 4. Theorem 5.2 uses external alphabet size 2^(u+v). Its exact minimum and positive-error construction extend to 2^N with N ≥ 2 min(u,v), for every positive integer precision. The dyadic rate proof uses the existing OpenAI obstruction.

The finite spectral estimate, Lemma 2.1, the graph estimates of Theorem 3.1 and Corollary 3.2, Proposition 5.1, Theorem 5.2(1) at positive error, Corollary 5.3 and Theorem 5.4 have paper proofs. The formal rate argument uses an asymptotic obstruction with a sum of absolute errors. The placement comparison uses the Gaussian width and realized maximal step cost. Applying the resulting coefficients to term counts requires the graph bound in Section 3.

## Compared statements

- `FourCyclesClaim.equivalence`. Theorem 1.1. The dyadic lower bound is equivalent to the negation of the crossing rule.
- `FourCyclesClaim.lowerBound`. Section 6. Public statement of the resulting dyadic lower bound.
- `FourCyclesClaim.rate`. Theorem 2.2(2). Public obstruction for sign tables at every integer C at least six.
- `CycleComparison.exists_digits`. Theorem 1.1. Existence of a signed binary expansion up to a given bit position.
- `CycleComparison.pieces`. Theorem 1.1. Number of terms after expanding every table.
- `CycleComparison.size_loss`. Theorem 1.1. Absorbing the polynomial factor in the exponential budget.
- `CycleComparison.Diamond.gap`. Theorem 2.2(1) and Section 6. Positivity of the difference in cost per bit.
- `CycleComparison.Diamond.no_resolves`. Theorem 2.2(1) and Section 6. Eventual obstruction for integer arrays with a denominator bound.
- `CycleComparison.Diamond.two_fifths`. Theorem 2.2(2). Specialization to rate 2/5 and C equal to six.
- `CycleComparison.Diamond.real_rate`. Theorem 2.2(3). Eventual bound for real arrays at the stated precision.
- `CycleComparison.Fixed.rank_half`. Theorem 5.2, exact case. Full real rank of an integer matrix congruent to the identity modulo two.
- `CycleComparison.Fixed.construct`. Theorem 5.2, exact case. Attainment by binary arrays and a scalar of one half per term for external alphabet size 2^(u+v).
- `CycleComparison.Fixed.optimal`. Theorem 5.2, exact case. Minimum number of terms with unrestricted real coefficients for external alphabet size 2^(u+v).
- `CycleComparison.Fixed.packed`. Theorem 5.2(2). Construction for every prefix length and positive precision for external alphabet size 2^(u+v).
- `CycleComparison.Fixed.single`. Theorem 5.2(2). One term at the full exponent budget for external alphabet size 2^(u+v).
- `CycleComparison.Optimum.width_lower`. Theorem 4.1. The two diagonal vectors give a lower bound for twice the Gaussian width.
- `CycleComparison.Optimum.width_symmetric`. Theorem 4.1. Exact width of the placement a, b, −a, −b.
- `CycleComparison.Optimum.sharp_geometry`. Theorem 4.1. A common upper bound in all finite dimensions and a maximizing planar placement with intersecting demand segments.
- `CycleComparison.Optimum.first_line`. Theorem 4.1. The first collinear placement realizes twice the infimum of the split proportions.
- `CycleComparison.Optimum.second_line`. Theorem 4.1. The other collinear placement realizes twice the distance from the supremum to one.
- `CycleComparison.Optimum.square`. Theorem 4.1. The square realizes the square root of two minus one for every nonempty admissible set of splits.
- `CycleComparison.Optimum.all_splits`. Theorem 4.1. The optimal constant when all splits are allowed.
- `CycleComparison.Optimum.fixed_split`. Theorem 4.1. Twice the larger of the two complementary proportions for a single split.
- `CycleComparison.Line.path_bound`. Theorem 4.2. On a path between endpoint values, the step constraint forces a lower bound on the total distance to the nearer endpoint.
- `CycleComparison.Line.find_crossing`. Theorem 4.2. Existence of the integer selected by the two quadratic inequalities in (4.2).
- `CycleComparison.Line.grid_le`. Theorem 4.2. The selected odd denominator maximizes the formula against every positive integer denominator.
- `CycleComparison.Line.folded_value`. Theorem 4.2. Exact objective of the reflected staircase for each allowed odd denominator.
- `CycleComparison.Line.width_eq_range`. Theorem 4.2. The Gaussian width of any periodic line placement equals its range.
- `CycleComparison.Line.line_geometry`. Theorem 4.2. The maximum over all nonconstant line placements with the actual largest step, attained with all demand intervals meeting at the midpoint.
- `CycleComparison.Line.line_error`. Theorem 4.2. Two explicit upper bounds and a zero lower bound for the error after subtracting the leading line asymptotic.
- `CycleComparison.Line.line_table`. Theorem 4.2. The five maximizing indices and exact values in the line column of Section 4.4.
- `CycleComparison.Line.line_rounded`. Theorem 4.2. The line values differ from the displayed decimals by less than one half of a unit in the last place.
- `CycleComparison.Line.eighteen`. Theorem 4.2. All eighteen positions, the largest step, the antipodal sum and the attained value 24/5.
- `CycleComparison.Polygon.polygon_table`. Theorem 4.3. Strict bounds for the rounding errors of the five polygon coefficients in Section 4.4.
- `CycleComparison.Polygon.polygon_bounds`. Theorem 4.3. The uniform lower and upper bounds in (4.4).
- `CycleComparison.Polygon.polygon_wins`. Theorem 4.3. For r < m ≤ 8r the regular polygon beats every allowed line value.
- `CycleComparison.Polygon.polygon_tie`. Theorem 4.3. At m = r both the polygon coefficient and the best line coefficient vanish.
- `CycleComparison.Polygon.line_wins`. Theorem 4.3. At m ≥ 9r the allowed denominator five gives a strict advantage over the polygon.
- `CycleComparison.Polygon.first_line_advantage`. Theorem 4.3. For r = 1 a line beats the polygon exactly when there are at least eighteen vertices.
- `CycleComparison.Polygon.coefficient_ne_rat`. Theorem 4.3. For m ≥ 4 and r < m the polygon coefficient differs from every rational number.
- `CycleComparison.Polygon.separation_increases`. Theorem 4.3. The advantage of denominator five over the polygon increases strictly for m ≥ 8r.
- `CycleComparison.Polygon.threshold`. Theorem 4.3. For each positive step bound a unique integer above 8r and at most 9r separates the two strict comparisons.
- `CycleComparison.Fixed.wide_optimal`. Section 5. For external alphabet size 2^N and N ≥ 2 min(u,v), the exact minimum is 2^(2(N−min(u,v))). A binary construction attains it.
- `CycleComparison.Fixed.wide_packed`. Section 5. With N ≥ 2 min(u,v), d = 2(N−min(u,v)), 0 ≤ f ≤ d and P ≥ 1, attain error at most 2^(−P) using 2^f terms and height exponent P(2^(d−f)−1).
- `CycleComparison.Polygon.projection_variation`. Section 3. The support in any direction is half the absolute projection sum over m consecutive edges.
- `CycleComparison.Polygon.width_formula`. Section 3. The Gaussian width of the unit regular 2m-gon is 2m sin(π/(2m)) for m ≥ 2.
- `CycleComparison.Polygon.normalized_objective`. Sections 3 and 4. For m ≥ 2 and 0 ≤ r ≤ m the largest allowed chord is attained and the normalized objective is the sine quotient.
- `CycleComparison.Polygon.geometric_eq`. Section 4. With the chord from vertex 0 to vertex r, the actual normalized polygon objective equals the coefficient.
- `CycleComparison.Polygon.placement_threshold`. Theorem 4.3. For positive r a unique 8r < M ≤ 9r separates domination of every nonconstant line for r < m < M from strict improvement by a six-level line for m ≥ M.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 49 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked revision.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/d6953eec4c058f915b07c3aec7b80609cb263ee0/docs/reproducibility.md) in the full repository. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/d6953eec4c058f915b07c3aec7b80609cb263ee0/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
