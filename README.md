# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/dyadic-four-cycles/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/dyadic-four-cycles/blob/7a13c52f09da8acfbf6f427a56468b2cb8e51256/output/pdf/FourCycles.pdf) · [Complete development](https://github.com/yxchen-leo/dyadic-four-cycles/tree/7a13c52f09da8acfbf6f427a56468b2cb8e51256)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/dyadic-four-cycles/blob/7a13c52f09da8acfbf6f427a56468b2cb8e51256/docs/theorem-map.md)

We identify a local four-cycle obstruction common to two arguments and prove three asymptotic bounds. At fixed widths u and v the minimum number of terms representing half the crossing tensor modulo one is 2^(2 max(u,v)), even for real coefficients. For any positive integer precision we construct an approximation for each allowed prefix length. We optimize the geometric coefficient for four sites in arbitrary finite Euclidean dimension and on a line for even cycles. On 2m sites with integer step bound r ≥ 1, the regular polygon beats every line for r < m < M, and six equally spaced levels on a line beat the polygon for m ≥ M. The transition is unique and satisfies 8r < M ≤ 9r.

Theorem 1.1 addresses the local crossing test in [MathOverflow 519718](https://mathoverflow.net/questions/519718). The broader comparison of the two Diophantine arguments is outside its scope. Theorem 2.2(2) has a width-dependent target. The explicit bounds for the two different finite tests are in the manuscript.

Section 4 concerns leading coefficients for placements. At unit step the line first improves on the regular polygon at eighteen sites. The comparison includes repeated positions on a line. The bound on the number of terms also needs the graph argument of Section 3. The exact statement in Theorem 5.2 allows arbitrary real coefficients for the lower bound, and binary arrays with half weights suffice for equality.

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
- `CycleComparison.Fixed.construct`. Theorem 5.2, exact case. Attainment by binary arrays and a scalar of one half per term.
- `CycleComparison.Fixed.optimal`. Theorem 5.2, exact case. Minimum number of terms with unrestricted real coefficients.
- `CycleComparison.Fixed.packed`. Theorem 5.2(2). Construction for every prefix length and positive precision.
- `CycleComparison.Fixed.single`. Theorem 5.2(2). One term at the full exponent budget.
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

The finite spectral estimate, Lemma 2.1, Section 3, Proposition 5.1, the positive-error lower bound in Theorem 5.2(1), Corollary 5.3 and Theorem 5.4 use paper proofs. The formal rate argument uses an asymptotic obstruction with a sum of absolute errors. The placement results compare geometric coefficients. Applying them to term counts still requires the graph bound in Section 3.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 42 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/7a13c52f09da8acfbf6f427a56468b2cb8e51256/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/7a13c52f09da8acfbf6f427a56468b2cb8e51256/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
