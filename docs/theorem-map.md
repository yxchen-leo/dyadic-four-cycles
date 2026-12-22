# Theorem map

[Manuscript](../output/pdf/FourCycles.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Lean proves Theorem 1.1, all three parts of Theorem 2.2 and the three placement theorems in Section 4. For Theorem 5.2 it proves the exact minimum with unrestricted real entries, attainment by binary arrays weighted by one half, and the construction at every positive integer precision. The dyadic lower bound uses the existing OpenAI obstruction.

## Independently stated results

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) gives the proofs in a separate environment. The [configuration](../lean/comparator.json) compares the types and referenced definitions of these 42 results.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1. The dyadic lower bound is equivalent to the negation of the crossing rule | [Solution](../lean/Solution.lean) | `FourCyclesClaim.equivalence` |
| Section 6. Public statement of the resulting dyadic lower bound | [Solution](../lean/Solution.lean) | `FourCyclesClaim.lowerBound` |
| Theorem 2.2(2). Public obstruction for sign tables at every integer C at least six | [Solution](../lean/Solution.lean) | `FourCyclesClaim.rate` |
| Theorem 1.1. Existence of a signed binary expansion up to a given bit position | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.exists_digits` |
| Theorem 1.1. Number of terms after expanding every table | [CycleExpansion](../lean/CycleExpansion.lean) | `CycleComparison.pieces` |
| Theorem 1.1. Absorbing the polynomial factor in the exponential budget | [CycleEquivalence](../lean/CycleEquivalence.lean) | `CycleComparison.size_loss` |
| Theorem 2.2(1) and Section 6. Positivity of the difference in cost per bit | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.gap` |
| Theorem 2.2(1) and Section 6. Eventual obstruction for integer arrays with a denominator bound | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.no_resolves` |
| Theorem 2.2(2). Specialization to rate 2/5 and C equal to six | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.two_fifths` |
| Theorem 2.2(3). Eventual bound for real arrays at the stated precision | [RealCycleBound](../lean/RealCycleBound.lean) | `CycleComparison.Diamond.real_rate` |
| Theorem 5.2, exact case. Full real rank of an integer matrix congruent to the identity modulo two | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.rank_half` |
| Theorem 5.2, exact case. Attainment by binary arrays and a scalar of one half per term | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.construct` |
| Theorem 5.2, exact case. Minimum number of terms with unrestricted real coefficients | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.optimal` |
| Theorem 5.2(2). Construction for every prefix length and positive precision | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.packed` |
| Theorem 5.2(2). One term at the full exponent budget | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.single` |
| Theorem 4.1. The two diagonal vectors give a lower bound for twice the Gaussian width | [TerminalWidth](../lean/TerminalWidth.lean) | `CycleComparison.Optimum.width_lower` |
| Theorem 4.1. Exact width of the placement a, b, −a, −b | [TerminalWidth](../lean/TerminalWidth.lean) | `CycleComparison.Optimum.width_symmetric` |
| Theorem 4.1. A common upper bound in all finite dimensions and a maximizing planar placement with intersecting demand segments | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.sharp_geometry` |
| Theorem 4.1. The first collinear placement realizes twice the infimum of the split proportions | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.first_line` |
| Theorem 4.1. The other collinear placement realizes twice the distance from the supremum to one | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.second_line` |
| Theorem 4.1. The square realizes the square root of two minus one for every nonempty admissible set of splits | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.square` |
| Theorem 4.1. The optimal constant when all splits are allowed | [PlacementExamples](../lean/PlacementExamples.lean) | `CycleComparison.Optimum.all_splits` |
| Theorem 4.1. Twice the larger of the two complementary proportions for a single split | [PlacementExamples](../lean/PlacementExamples.lean) | `CycleComparison.Optimum.fixed_split` |
| Theorem 4.2. On a path between endpoint values, the step constraint forces a lower bound on the total distance to the nearer endpoint | [LinePath](../lean/LinePath.lean) | `CycleComparison.Line.path_bound` |
| Theorem 4.2. Existence of the integer selected by the two quadratic inequalities in (4.2) | [LineBound](../lean/LineBound.lean) | `CycleComparison.Line.find_crossing` |
| Theorem 4.2. The selected odd denominator maximizes the formula against every positive integer denominator | [LineBound](../lean/LineBound.lean) | `CycleComparison.Line.grid_le` |
| Theorem 4.2. Exact objective of the reflected staircase for each allowed odd denominator | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.folded_value` |
| Theorem 4.2. The Gaussian width of any periodic line placement equals its range | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.width_eq_range` |
| Theorem 4.2. The maximum over all nonconstant line placements with the actual largest step, attained with all demand intervals meeting at the midpoint | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.line_geometry` |
| Theorem 4.2. Two explicit upper bounds and a zero lower bound for the error after subtracting the leading line asymptotic | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.line_error` |
| Theorem 4.2. The five maximizing indices and exact values in the line column of Section 4.4 | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.line_table` |
| Theorem 4.2. The line values differ from the displayed decimals by less than one half of a unit in the last place | [PlacementExamples](../lean/PlacementExamples.lean) | `CycleComparison.Line.line_rounded` |
| Theorem 4.2. All eighteen positions, the largest step, the antipodal sum and the attained value 24/5 | [PlacementExamples](../lean/PlacementExamples.lean) | `CycleComparison.Line.eighteen` |
| Theorem 4.3. Strict bounds for the rounding errors of the five polygon coefficients in Section 4.4 | [PolygonTable](../lean/PolygonTable.lean) | `CycleComparison.Polygon.polygon_table` |
| Theorem 4.3. The uniform lower and upper bounds in (4.4) | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.polygon_bounds` |
| Theorem 4.3. For r &lt; m ≤ 8r the regular polygon beats every allowed line value | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.polygon_wins` |
| Theorem 4.3. At m = r both the polygon coefficient and the best line coefficient vanish | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.polygon_tie` |
| Theorem 4.3. At m ≥ 9r the allowed denominator five gives a strict advantage over the polygon | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.line_wins` |
| Theorem 4.3. For r = 1 a line beats the polygon exactly when there are at least eighteen vertices | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.first_line_advantage` |
| Theorem 4.3. For m ≥ 4 and r &lt; m the polygon coefficient differs from every rational number | [PolygonSeparation](../lean/PolygonSeparation.lean) | `CycleComparison.Polygon.coefficient_ne_rat` |
| Theorem 4.3. The advantage of denominator five over the polygon increases strictly for m ≥ 8r | [PolygonCompare](../lean/PolygonCompare.lean) | `CycleComparison.Polygon.separation_increases` |
| Theorem 4.3. For each positive step bound a unique integer above 8r and at most 9r separates the two strict comparisons | [PolygonThreshold](../lean/PolygonThreshold.lean) | `CycleComparison.Polygon.threshold` |

## Further declarations

The [audit](../lean/audit.json) also checks the axioms and replays the dependencies of the following 86 results. They have no separate specification in the comparison file.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1. Identity for the chosen digits | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.digit_eq` |
| Theorem 1.1. Padding an unused part of a width with zeros preserves the sum | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.pad_signs` |
| Theorem 1.1. Value of a padded dyadic table | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.sign_eval` |
| Theorem 1.1. Exponents of either sign give a dyadic table up to an integer | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.mod_sign` |
| Theorem 1.1. Number of quadruples of digit positions | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.pick_card` |
| Theorem 1.1. Expansion of the product of four entries | [CycleDigits](../lean/CycleDigits.lean) | `CycleComparison.product_digits` |
| Theorem 1.1. The dyadic lower bound excludes the crossing rule | [CycleEquivalence](../lean/CycleEquivalence.lean) | `CycleComparison.no_crossing_of_lower` |
| Theorem 1.1. Both implications before the public wrapper | [CycleEquivalence](../lean/CycleEquivalence.lean) | `CycleComparison.cycle_iff` |
| Theorem 1.1. Expansion of a contraction into sign contractions | [CycleExpansion](../lean/CycleExpansion.lean) | `CycleComparison.expand` |
| Theorem 1.1. Scaled contraction as a sum of dyadic tables plus an integer | [CycleExpansion](../lean/CycleExpansion.lean) | `CycleComparison.split_scaled` |
| Theorem 1.1. From a bounded crossing approximation to a dyadic one | [CycleExpansion](../lean/CycleExpansion.lean) | `CycleComparison.scale_approx` |
| Theorem 1.1. Integer size of a sign | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.signInt` |
| Theorem 1.1. Real size of a sign | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.signReal` |
| Theorem 1.1. Bounds on exponent and entries of the truncated term | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.lower_small` |
| Theorem 1.1. Absolute bound after summing the internal labels | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.entryBound` |
| Theorem 1.1. Scaled truncation error for one term | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.lower_close` |
| Theorem 1.1. Scaled truncation error for the sum | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.sum_lower_close` |
| Theorem 1.1. Combining the approximation error and the error of truncation | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.scale_error` |
| Theorem 1.1. Term count after rounding the exponent down | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.exp_bound` |
| Theorem 1.1. Failure of the dyadic lower bound implies the crossing rule | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.crossing_of_not_lower` |
| Theorem 1.1. Negating the crossing rule gives the dyadic lower bound | [CycleLower](../lean/CycleLower.lean) | `CycleComparison.lower_of_no_crossing` |
| Section 6. Applying the conversion to that obstruction | [CycleViaOpenAI](../lean/CycleViaOpenAI.lean) | `CycleComparison.cycle_lower_bound_via_openai` |
| Theorem 2.2(1) and Section 6. From pointwise error to a sum of absolute errors | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.l1` |
| Theorem 2.2(2). Deduction of the eventual rate by truncation | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.dyadic_rate` |
| Theorem 2.2(1) and Section 6. Side, diagonal and center distances in the diamond | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.metric` |
| Theorem 2.2(1) and Section 6. Two opposite equalities give a target of cost four | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.target` |
| Theorem 2.2(1) and Section 6. Width bound for sharing a label among the four sites | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.width` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex zero | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.at0` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex one | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.at1` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex two | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.at2` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex three | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.at3` |
| Theorem 2.2(1) and Section 6. Logarithm of the cardinality of the word alphabet | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.bitsLabel` |
| Theorem 2.2(1) and Section 6. Number of entries at width N | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.cardI` |
| Theorem 2.2(1) and Section 6. The four outputs determine a configuration | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.labels_inj` |
| Theorem 2.2(1) and Section 6. Supplying an arbitrary tensor through the center | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.any_price` |
| Theorem 2.2(1) and Section 6. Identification of the tensor power with the indicator | [DiamondGeometry](../lean/DiamondGeometry.lean) | `CycleComparison.Diamond.Y_eq` |
| Theorem 2.2(1) and Section 6. Cost of an unweighted contraction | [DiamondPrice](../lean/DiamondPrice.lean) | `CycleComparison.Diamond.term_price` |
| Theorem 2.2(1) and Section 6. Cost of a scaled contraction | [DiamondPrice](../lean/DiamondPrice.lean) | `CycleComparison.Diamond.val_price` |
| Theorem 2.2(1) and Section 6. Cost of the sum with a shared term index | [DiamondPrice](../lean/DiamondPrice.lean) | `CycleComparison.Diamond.price_sum` |
| Theorem 2.2(1) and Section 6. An individual coefficient times an integer on the required grid | [DiamondPrice](../lean/DiamondPrice.lean) | `CycleComparison.Diamond.grid` |
| Theorem 2.2(1) and Section 6. The whole sum lies on the grid | [DiamondPrice](../lean/DiamondPrice.lean) | `CycleComparison.Diamond.grid_sum` |
| Theorem 5.2, exact case. Factorization across the two crossing edges | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.cut_eval` |
| Theorem 5.2, exact case. Matrix product for twice the sum of contractions | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.flatten` |
| Theorem 5.2, exact case. Rank bound for an arbitrary finite alphabet | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.width_bound` |
| Theorem 5.2, exact case. Rotation by one vertex preserves evaluation | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.turn_eval` |
| Theorem 5.2, exact case. Rotation preserves exact representation | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.Exact.turn` |
| Theorem 5.2, exact case. Exchanging the two widths in an exact representation | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.Attain.swap` |
| Theorem 5.2, exact case. Lower bound from the first cut | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.one_cut` |
| Theorem 5.2, exact case. Lower bound using the larger width | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.required` |
| Theorem 5.2, exact case. Value of one term comparing two blocks and a fixed pair | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.route_eval` |
| Theorem 5.2, exact case. Exact representation by summing the routed terms | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.solved_route` |
| Theorem 5.2, exact case. Each routed term has binary entries with a single factor of one half | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.route_binary` |
| Theorem 5.2, exact case. Rotation preserves the construction with one half per term | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.Bits.swap` |
| Theorem 5.2, exact case. Count when the first width is at least the second | [FixedExact](../lean/FixedExact.lean) | `CycleComparison.Fixed.route_count` |
| Theorem 5.2(2). Rotation preserves the error and coefficient bounds | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.Approx.swap` |
| Theorem 5.2(2). Four local factors for the ratio of powers | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.digit_split` |
| Theorem 5.2(2). Value after the path and prefix tests | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.packed_eval` |
| Theorem 5.2(2). Congruence or small error for the three suffix comparisons | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.digit_spec` |
| Theorem 5.2(2). Coefficient bounds for each local array | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.pack_bounds` |
| Theorem 5.2(2). Modular error of the sum for arbitrary finite split alphabets | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.pack_error` |
| Theorem 5.2(2). Term count when the first width is at least the second | [FixedPacking](../lean/FixedPacking.lean) | `CycleComparison.Fixed.packed_count` |
| Section 6. Assembly of the OpenAI obstruction to the crossing rule | [OpenAICrossing](../lean/OpenAICrossing.lean) | `CycleComparison.openai_noCrossing` |
| Section 6. Assembly of the asymptotic robust obstruction | [OpenAIRobust](../lean/OpenAIRobust.lean) | `CycleComparison.openai_robust` |
| Theorem 2.2(3). Exact identity for the rounded and scaled contraction | [RealCycle](../lean/RealCycle.lean) | `CycleComparison.Diamond.RealTerm.trunc_price_identity` |
| Theorem 2.2(3). Rounding error in one contraction | [RealCycle](../lean/RealCycle.lean) | `CycleComparison.Diamond.RealTerm.approx_bound` |
| Theorem 2.2(3). Combined scaled error over all terms | [RealCycle](../lean/RealCycle.lean) | `CycleComparison.Diamond.RealTerm.all_errors` |
| Theorem 2.2(3). Combining the two pointwise errors | [RealCycleBound](../lean/RealCycleBound.lean) | `CycleComparison.Diamond.scale_six` |
| Theorem 2.2(3). Rounding a nonnegative magnitude on the binary grid | [RealRounding](../lean/RealRounding.lean) | `CycleComparison.Diamond.Round.floor_aux` |
| Theorem 2.2(3). Rounding toward zero controls magnitude and absolute error | [RealRounding](../lean/RealRounding.lean) | `CycleComparison.Diamond.Round.bounds` |
| Theorem 2.2(3). Error of a product of four rounded factors | [RealRounding](../lean/RealRounding.lean) | `CycleComparison.Diamond.Round.prod_bound` |
| Theorem 4.1. First absolute moment of a real standard Gaussian in the width normalization | [TerminalWidth](../lean/TerminalWidth.lean) | `CycleComparison.Optimum.normal_abs` |
| Theorem 4.1. The expected absolute projection is proportional to the length of the projected vector | [TerminalWidth](../lean/TerminalWidth.lean) | `CycleComparison.Optimum.projection` |
| Theorem 4.1. Positivity of the maximum of the three candidate constants | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.sharp_pos` |
| Theorem 4.1. Scalar bound using the split endpoints, the diagonal norm inequality and the lower bound on width | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.cost_bound` |
| Theorem 4.1. Upper bound for every placement of positive width in any finite dimension | [TerminalBound](../lean/TerminalBound.lean) | `CycleComparison.Optimum.ratio_le` |
| Theorem 4.2. The sum of the two arc bounds controls the depth of a full period | [LinePath](../lean/LinePath.lean) | `CycleComparison.Line.depth_sum` |
| Theorem 4.2. The affine family of upper bounds for the normalized objective in (4.3) | [LinePath](../lean/LinePath.lean) | `CycleComparison.Line.cost_line` |
| Theorem 4.2. The odd denominator selected by (4.2) is in the permitted range | [LineBound](../lean/LineBound.lean) | `CycleComparison.Line.crossing.allowed_odd` |
| Theorem 4.2. The two adjacent affine bounds control all normalized placements | [LineBound](../lean/LineBound.lean) | `CycleComparison.Line.line_le` |
| Theorem 4.2. Antipodal values of the reflected staircase sum to one | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.opposite` |
| Theorem 4.2. The reflected staircase satisfies the step constraints and attains its largest step | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.admissible` |
| Theorem 4.2. Sum of the depths on the first half of the odd staircase | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.stair_cost` |
| Theorem 4.2. Each antipodal interval of the staircase contains one half | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.concurrent` |
| Theorem 4.2. Attainment and the optimal bound after normalizing the range | [LineRealizer](../lean/LineRealizer.lean) | `CycleComparison.Line.line_optimum` |
| Theorem 4.2. Equivalence of the step count and the ceiling bound on the denominator | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.allowed_iff` |
| Theorem 4.2. Passage from an arbitrary nonconstant range to the normalized upper bound | [LineGeometry](../lean/LineGeometry.lean) | `CycleComparison.Line.original_le` |

## Statements outside the comparison

| Passage | Evidence and limits |
| --- | --- |
| Section 1, relationship to MathOverflow 519718 | The two translations are formal proofs. The broader comparison of the Diophantine arguments is a question about two theories, beyond this equivalence. |
| Section 2, equations (2.1) to (2.3) and Lemma 2.1 | The paper uses the modular approximation theorem of OpenAI and the Frobenius norm. The formal proof of Theorem 2.2 uses the robust obstruction with an absolute sum as explained in Section 6. It does not prove this particular finite inequality or entropy estimate. |
| Theorem 3.1 and its refinement by individual costs | The arbitrary graph, restricted output alphabet, individual costs and explicit entropy loss are treated on paper. Lean rounds real arrays on the four-cycle in the regime of Theorem 2.2(3). |
| Section 3, equation (3.5) and Corollary 3.2 | The regular polygon bound, both square tests beginning at N = 200 and their numerical consequences use the finite estimate. The two tests specialize to different targets. Python checks the initial constants. |
| Proposition 5.1 | The tradeoff when the graph may vary, including the consequence for the necessary coefficient bound, uses the finite estimate. |
| Theorem 5.2(1) | The lower bound at positive error uses the finite spectral estimate. The Lean rank theorem is for zero error. |
| Corollary 5.3 | The lower bound at positive error and the optimization of the prefix length for a prescribed height are on paper, including the balanced limit. |
| Theorem 5.4 | The exact cut bound, its attainment for the stated divisibility and parity, and both assertions at positive error concern a fixed power of a cycle. The Lean proofs in Section 5 are for the square with opposite sides of equal width. |

## Sources of the two tests

The five [definitions](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L11-L30) used here include the variable target in Definition 2. The [next definition](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L32-L34) uses half the indicator at all widths. These two predicates use different sequences of targets and errors. See the [proof outline](proof-outline.md) for the quantifiers.

In the [OpenAI definitions](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean#L28-L81), the class NoCrossing has one field asserting the negation of CrossingRule. Theorem 1.1 states the equivalence with this negation. The sentence in Section 6 asserting the actual dyadic lower bound also needs the proof of the obstruction.

The fixed-width terms in [FixedExact](../lean/FixedExact.lean) sum over both horizontal and both vertical indices. The construction for positive error uses arbitrary bijections between alphabets of the right sizes. Their choice only relabels strings. Both sides of each equality use the same bijection. In the paper the blocks are contiguous for ease of reading.

[Verification record](../verification/README.md) · [Reproduction guide](reproducibility.md)
