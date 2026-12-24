# Theorem map

[Manuscript](../output/pdf/FourCycles.pdf) · [Lean project](../lean/README.md) · [Machine-readable map](../formalization.yaml)

Lean proves Theorems 1.1 and 2.2, the regular polygon geometry in Section 3, and all three placement theorems in Section 4. Theorem 5.2 uses external alphabet size 2^(u+v). Its exact minimum and positive-error construction extend to 2^N with N ≥ 2 min(u,v), for every positive integer precision. The dyadic rate proof uses the existing OpenAI obstruction.

## Independently stated results

[Challenge.lean](../lean/Challenge.lean) imports Mathlib only. [Solution.lean](../lean/Solution.lean) gives the proofs in a separate environment. The [configuration](../lean/comparator.json) compares the types and referenced definitions of these 49 results.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1. The dyadic lower bound is equivalent to the negation of the crossing rule | [Solution](../lean/Solution.lean#L14) | `FourCyclesClaim.equivalence` |
| Section 6. Public statement of the resulting dyadic lower bound | [Solution](../lean/Solution.lean#L18) | `FourCyclesClaim.lowerBound` |
| Theorem 2.2(2). For each integer C ≥ 6 and 0 ≤ δ < √2 − 1, eventually no J ≤ 2^(δN) sign tables of widths summing to N with weights 2^(−h), h a nonnegative integer, approximate 2^(−CN)Y modulo one to entrywise error ≤ 2^(−2CN) | [Solution](../lean/Solution.lean#L22) | `FourCyclesClaim.rate` |
| Theorem 1.1. Existence of a signed binary expansion up to a given bit position | [CycleDigits](../lean/CycleDigits.lean#L15) | `CycleComparison.exists_digits` |
| Theorem 1.1. Number of terms after expanding every table | [CycleExpansion](../lean/CycleExpansion.lean#L52) | `CycleComparison.pieces` |
| Theorem 1.1. Absorbing the polynomial factor in the exponential budget | [CycleEquivalence](../lean/CycleEquivalence.lean#L13) | `CycleComparison.size_loss` |
| Theorem 2.2(1) and Section 6. Positivity of the difference in cost per bit | [DiamondBound](../lean/DiamondBound.lean#L42) | `CycleComparison.Diamond.gap` |
| Theorem 2.2(1) and Section 6. Fix integers K ≥ 0 and v₀ ≥ 1 and a real 0 ≤ δ < √2 − 1. For all sufficiently large N, no J ≤ 2^(δN) integer-array terms with u + v ≤ N and weights 2^e, e an integer ≥ −KN, approximate Y modulo 2^(v₀N) to entrywise error ≤ 2^(−5N) | [DiamondBound](../lean/DiamondBound.lean#L50) | `CycleComparison.Diamond.no_resolves` |
| Theorem 2.2(2). Specialization to rate 2/5 and C equal to six | [DiamondBound](../lean/DiamondBound.lean#L103) | `CycleComparison.Diamond.two_fifths` |
| Theorem 2.2(3). Fix integers B ≥ 0 and C ≥ 1 and a real 0 ≤ δ < √2 − 1. For all sufficiently large N, no J ≤ 2^(δN) real-array terms with u + v ≤ N and absolute entries ≤ 2^(BN) approximate 2^(−CN)Y modulo one to entrywise error ≤ 2^(−(C+6)N) | [RealCycleBound](../lean/RealCycleBound.lean#L44) | `CycleComparison.Diamond.real_rate` |
| Theorem 5.2, exact case. Full real rank of an integer matrix congruent to the identity modulo two | [FixedExact](../lean/FixedExact.lean#L62) | `CycleComparison.Fixed.rank_half` |
| Theorem 5.2, exact case. Attainment by binary arrays and a scalar of one half per term for external alphabet size 2^(u+v). | [FixedExact](../lean/FixedExact.lean#L235) | `CycleComparison.Fixed.construct` |
| Theorem 5.2, exact case. Minimum number of terms with unrestricted real coefficients for external alphabet size 2^(u+v). | [FixedExact](../lean/FixedExact.lean#L241) | `CycleComparison.Fixed.optimal` |
| Theorem 5.2(2). Construction for every prefix length and positive precision for external alphabet size 2^(u+v). | [FixedPacking](../lean/FixedPacking.lean#L181) | `CycleComparison.Fixed.packed` |
| Theorem 5.2(2). One term at the full exponent budget for external alphabet size 2^(u+v). | [FixedPacking](../lean/FixedPacking.lean#L188) | `CycleComparison.Fixed.single` |
| Theorem 4.1. The two diagonal vectors give a lower bound for twice the Gaussian width | [TerminalWidth](../lean/TerminalWidth.lean#L119) | `CycleComparison.Optimum.width_lower` |
| Theorem 4.1. Exact width of the placement a, b, −a, −b | [TerminalWidth](../lean/TerminalWidth.lean#L139) | `CycleComparison.Optimum.width_symmetric` |
| Theorem 4.1. A common upper bound in all finite dimensions and a maximizing planar placement with intersecting demand segments | [TerminalBound](../lean/TerminalBound.lean#L232) | `CycleComparison.Optimum.sharp_geometry` |
| Theorem 4.1. The first collinear placement realizes twice the infimum of the split proportions | [TerminalBound](../lean/TerminalBound.lean#L198) | `CycleComparison.Optimum.first_line` |
| Theorem 4.1. The other collinear placement realizes twice the distance from the supremum to one | [TerminalBound](../lean/TerminalBound.lean#L207) | `CycleComparison.Optimum.second_line` |
| Theorem 4.1. The square realizes the square root of two minus one for every nonempty admissible set of splits | [TerminalBound](../lean/TerminalBound.lean#L216) | `CycleComparison.Optimum.square` |
| Theorem 4.1. The optimal constant when all splits are allowed | [PlacementExamples](../lean/PlacementExamples.lean#L20) | `CycleComparison.Optimum.all_splits` |
| Theorem 4.1. Twice the larger of the two complementary proportions for a single split | [PlacementExamples](../lean/PlacementExamples.lean#L29) | `CycleComparison.Optimum.fixed_split` |
| Theorem 4.2. On a path between endpoint values, the step constraint forces a lower bound on the total distance to the nearer endpoint | [LinePath](../lean/LinePath.lean#L126) | `CycleComparison.Line.path_bound` |
| Theorem 4.2. Existence of the integer selected by the two quadratic inequalities in (4.2) | [LineBound](../lean/LineBound.lean#L29) | `CycleComparison.Line.find_crossing` |
| Theorem 4.2. The selected odd denominator maximizes the formula against every positive integer denominator | [LineBound](../lean/LineBound.lean#L86) | `CycleComparison.Line.grid_le` |
| Theorem 4.2. Exact objective of the reflected staircase for each allowed odd denominator | [LineRealizer](../lean/LineRealizer.lean#L228) | `CycleComparison.Line.folded_value` |
| Theorem 4.2. The Gaussian width of any periodic line placement equals its range | [LineGeometry](../lean/LineGeometry.lean#L52) | `CycleComparison.Line.width_eq_range` |
| Theorem 4.2. The maximum over all nonconstant line placements with the actual largest step, attained with all demand intervals meeting at the midpoint | [LineGeometry](../lean/LineGeometry.lean#L118) | `CycleComparison.Line.line_geometry` |
| Theorem 4.2. Two explicit upper bounds and a zero lower bound for the error after subtracting the leading line asymptotic | [LineGeometry](../lean/LineGeometry.lean#L141) | `CycleComparison.Line.line_error` |
| Theorem 4.2. The five maximizing indices and exact values in the line column of Section 4.4 | [LineGeometry](../lean/LineGeometry.lean#L190) | `CycleComparison.Line.line_table` |
| Theorem 4.2. The line values differ from the displayed decimals by less than one half of a unit in the last place | [PlacementExamples](../lean/PlacementExamples.lean#L44) | `CycleComparison.Line.line_rounded` |
| Theorem 4.2. All eighteen positions, the largest step, the antipodal sum and the attained value 24/5 | [PlacementExamples](../lean/PlacementExamples.lean#L53) | `CycleComparison.Line.eighteen` |
| Theorem 4.3. Strict bounds for the rounding errors of the five polygon coefficients in Section 4.4 | [PolygonTable](../lean/PolygonTable.lean#L101) | `CycleComparison.Polygon.polygon_table` |
| Theorem 4.3. The uniform lower and upper bounds in (4.4) | [PolygonCompare](../lean/PolygonCompare.lean#L62) | `CycleComparison.Polygon.polygon_bounds` |
| Theorem 4.3. For r < m ≤ 8r the regular polygon beats every allowed line value | [PolygonCompare](../lean/PolygonCompare.lean#L94) | `CycleComparison.Polygon.polygon_wins` |
| Theorem 4.3. At m = r both the polygon coefficient and the best line coefficient vanish | [PolygonCompare](../lean/PolygonCompare.lean#L114) | `CycleComparison.Polygon.polygon_tie` |
| Theorem 4.3. At m ≥ 9r the allowed denominator five gives a strict advantage over the polygon | [PolygonCompare](../lean/PolygonCompare.lean#L125) | `CycleComparison.Polygon.line_wins` |
| Theorem 4.3. For r = 1 a line beats the polygon exactly when there are at least eighteen vertices | [PolygonCompare](../lean/PolygonCompare.lean#L159) | `CycleComparison.Polygon.first_line_advantage` |
| Theorem 4.3. For m ≥ 4 and r < m the polygon coefficient differs from every rational number | [PolygonSeparation](../lean/PolygonSeparation.lean#L138) | `CycleComparison.Polygon.coefficient_ne_rat` |
| Theorem 4.3. The advantage of denominator five over the polygon increases strictly for m ≥ 8r | [PolygonCompare](../lean/PolygonCompare.lean#L182) | `CycleComparison.Polygon.separation_increases` |
| Theorem 4.3. For each positive step bound a unique integer above 8r and at most 9r separates the two strict comparisons | [PolygonThreshold](../lean/PolygonThreshold.lean#L26) | `CycleComparison.Polygon.threshold` |
| Section 5. For external alphabet size 2^N and N ≥ 2 min(u,v), the exact minimum is 2^(2(N−min(u,v))). A binary construction attains it. | [FixedExact](../lean/FixedExact.lean#L216) | `CycleComparison.Fixed.wide_optimal` |
| Section 5. With N ≥ 2 min(u,v), d = 2(N−min(u,v)), 0 ≤ f ≤ d and P ≥ 1, attain error at most 2^(−P) using 2^f terms and height exponent P(2^(d−f)−1). | [FixedPacking](../lean/FixedPacking.lean#L170) | `CycleComparison.Fixed.wide_packed` |
| Section 3. The support in any direction is half the absolute projection sum over m consecutive edges. | [PolygonWidth](../lean/PolygonWidth.lean#L63) | `CycleComparison.Polygon.projection_variation` |
| Section 3. The Gaussian width of the unit regular 2m-gon is 2m sin(π/(2m)) for m ≥ 2. | [PolygonWidth](../lean/PolygonWidth.lean#L95) | `CycleComparison.Polygon.width_formula` |
| Sections 3 and 4. For m ≥ 2 and 0 ≤ r ≤ m the largest allowed chord is attained and the normalized objective is the sine quotient. | [PolygonWidth](../lean/PolygonWidth.lean#L114) | `CycleComparison.Polygon.normalized_objective` |
| Section 4. With the chord from vertex 0 to vertex r, the actual normalized polygon objective equals the coefficient. | [PolygonGeometry](../lean/PolygonGeometry.lean#L31) | `CycleComparison.Polygon.geometric_eq` |
| Theorem 4.3. For positive r a unique 8r < M ≤ 9r separates domination of every nonconstant line for r < m < M from strict improvement by a six-level line for m ≥ M. | [PolygonGeometry](../lean/PolygonGeometry.lean#L83) | `CycleComparison.Polygon.placement_threshold` |

## Further declarations

The [audit](../lean/audit.json) also checks the axioms and replays the dependencies of the following 112 results. They have no separate specification in the comparison file.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1. Identity for the chosen digits | [CycleDigits](../lean/CycleDigits.lean#L40) | `CycleComparison.digit_eq` |
| Theorem 1.1. Padding an unused part of a width with zeros preserves the sum | [CycleDigits](../lean/CycleDigits.lean#L58) | `CycleComparison.pad_signs` |
| Theorem 1.1. Value of a padded dyadic table | [CycleDigits](../lean/CycleDigits.lean#L86) | `CycleComparison.sign_eval` |
| Theorem 1.1. Exponents of either sign give a dyadic table up to an integer | [CycleDigits](../lean/CycleDigits.lean#L96) | `CycleComparison.mod_sign` |
| Theorem 1.1. Number of quadruples of digit positions | [CycleDigits](../lean/CycleDigits.lean#L114) | `CycleComparison.pick_card` |
| Theorem 1.1. Expansion of the product of four entries | [CycleDigits](../lean/CycleDigits.lean#L118) | `CycleComparison.product_digits` |
| Theorem 1.1. The dyadic lower bound excludes the crossing rule | [CycleEquivalence](../lean/CycleEquivalence.lean#L43) | `CycleComparison.no_crossing_of_lower` |
| Theorem 1.1. Both implications before the public wrapper | [CycleEquivalence](../lean/CycleEquivalence.lean#L56) | `CycleComparison.cycle_iff` |
| Theorem 1.1. Expansion of a contraction into sign contractions | [CycleExpansion](../lean/CycleExpansion.lean#L19) | `CycleComparison.expand` |
| Theorem 1.1. Scaled contraction as a sum of dyadic tables plus an integer | [CycleExpansion](../lean/CycleExpansion.lean#L37) | `CycleComparison.split_scaled` |
| Theorem 1.1. From a bounded crossing approximation to a dyadic one | [CycleExpansion](../lean/CycleExpansion.lean#L56) | `CycleComparison.scale_approx` |
| Theorem 1.1. Integer size of a sign | [CycleLower](../lean/CycleLower.lean#L27) | `CycleComparison.signInt` |
| Theorem 1.1. Real size of a sign | [CycleLower](../lean/CycleLower.lean#L28) | `CycleComparison.signReal` |
| Theorem 1.1. Bounds on exponent and entries of the truncated term | [CycleLower](../lean/CycleLower.lean#L30) | `CycleComparison.lower_small` |
| Theorem 1.1. Absolute bound after summing the internal labels | [CycleLower](../lean/CycleLower.lean#L53) | `CycleComparison.entryBound` |
| Theorem 1.1. Scaled truncation error for one term | [CycleLower](../lean/CycleLower.lean#L72) | `CycleComparison.lower_close` |
| Theorem 1.1. Scaled truncation error for the sum | [CycleLower](../lean/CycleLower.lean#L101) | `CycleComparison.sum_lower_close` |
| Theorem 1.1. Combining the approximation error and the error of truncation | [CycleLower](../lean/CycleLower.lean#L116) | `CycleComparison.scale_error` |
| Theorem 1.1. Term count after rounding the exponent down | [CycleLower](../lean/CycleLower.lean#L133) | `CycleComparison.exp_bound` |
| Theorem 1.1. Failure of the dyadic lower bound implies the crossing rule | [CycleLower](../lean/CycleLower.lean#L148) | `CycleComparison.crossing_of_not_lower` |
| Theorem 1.1. Negating the crossing rule gives the dyadic lower bound | [CycleLower](../lean/CycleLower.lean#L175) | `CycleComparison.lower_of_no_crossing` |
| Section 6. Applying the conversion to that obstruction | [CycleViaOpenAI](../lean/CycleViaOpenAI.lean#L11) | `CycleComparison.cycle_lower_bound_via_openai` |
| Theorem 2.2(1) and Section 6. From pointwise error to a sum of absolute errors | [DiamondBound](../lean/DiamondBound.lean#L28) | `CycleComparison.Diamond.l1` |
| Theorem 2.2(2). Deduction of the eventual rate by truncation | [DiamondBound](../lean/DiamondBound.lean#L72) | `CycleComparison.Diamond.dyadic_rate` |
| Theorem 2.2(1) and Section 6. Side, diagonal and center distances in the diamond | [DiamondGeometry](../lean/DiamondGeometry.lean#L27) | `CycleComparison.Diamond.metric` |
| Theorem 2.2(1) and Section 6. Two opposite equalities give a target of cost four | [DiamondGeometry](../lean/DiamondGeometry.lean#L36) | `CycleComparison.Diamond.target` |
| Theorem 2.2(1) and Section 6. Width bound for sharing a label among the four sites | [DiamondGeometry](../lean/DiamondGeometry.lean#L43) | `CycleComparison.Diamond.width` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex zero | [DiamondGeometry](../lean/DiamondGeometry.lean#L65) | `CycleComparison.Diamond.at0` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex one | [DiamondGeometry](../lean/DiamondGeometry.lean#L67) | `CycleComparison.Diamond.at1` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex two | [DiamondGeometry](../lean/DiamondGeometry.lean#L69) | `CycleComparison.Diamond.at2` |
| Theorem 2.2(1) and Section 6. Locality of the output at vertex three | [DiamondGeometry](../lean/DiamondGeometry.lean#L71) | `CycleComparison.Diamond.at3` |
| Theorem 2.2(1) and Section 6. Logarithm of the cardinality of the word alphabet | [DiamondGeometry](../lean/DiamondGeometry.lean#L74) | `CycleComparison.Diamond.bitsLabel` |
| Theorem 2.2(1) and Section 6. Number of entries at width N | [DiamondGeometry](../lean/DiamondGeometry.lean#L78) | `CycleComparison.Diamond.cardI` |
| Theorem 2.2(1) and Section 6. The four outputs determine a configuration | [DiamondGeometry](../lean/DiamondGeometry.lean#L84) | `CycleComparison.Diamond.labels_inj` |
| Theorem 2.2(1) and Section 6. Supplying an arbitrary tensor through the center | [DiamondGeometry](../lean/DiamondGeometry.lean#L93) | `CycleComparison.Diamond.any_price` |
| Theorem 2.2(1) and Section 6. Identification of the tensor power with the indicator | [DiamondGeometry](../lean/DiamondGeometry.lean#L100) | `CycleComparison.Diamond.Y_eq` |
| Theorem 2.2(1) and Section 6. Cost of an unweighted contraction | [DiamondPrice](../lean/DiamondPrice.lean#L16) | `CycleComparison.Diamond.term_price` |
| Theorem 2.2(1) and Section 6. Cost of a scaled contraction | [DiamondPrice](../lean/DiamondPrice.lean#L63) | `CycleComparison.Diamond.val_price` |
| Theorem 2.2(1) and Section 6. Cost of the sum with a shared term index | [DiamondPrice](../lean/DiamondPrice.lean#L69) | `CycleComparison.Diamond.price_sum` |
| Theorem 2.2(1) and Section 6. An individual coefficient times an integer on the required grid | [DiamondPrice](../lean/DiamondPrice.lean#L82) | `CycleComparison.Diamond.grid` |
| Theorem 2.2(1) and Section 6. The whole sum lies on the grid | [DiamondPrice](../lean/DiamondPrice.lean#L91) | `CycleComparison.Diamond.grid_sum` |
| Theorem 5.2, exact case. Factorization across the two crossing edges | [FixedExact](../lean/FixedExact.lean#L87) | `CycleComparison.Fixed.cut_eval` |
| Theorem 5.2, exact case. Matrix product for twice the sum of contractions | [FixedExact](../lean/FixedExact.lean#L95) | `CycleComparison.Fixed.flatten` |
| Theorem 5.2, exact case. Rank bound for an arbitrary finite alphabet | [FixedExact](../lean/FixedExact.lean#L101) | `CycleComparison.Fixed.width_bound` |
| Theorem 5.2, exact case. Rotation by one vertex preserves evaluation | [FixedExact](../lean/FixedExact.lean#L117) | `CycleComparison.Fixed.turn_eval` |
| Theorem 5.2, exact case. Rotation preserves exact representation | [FixedExact](../lean/FixedExact.lean#L124) | `CycleComparison.Fixed.Exact.turn` |
| Theorem 5.2, exact case. Exchanging the two widths in an exact representation | [FixedExact](../lean/FixedExact.lean#L128) | `CycleComparison.Fixed.Attain.swap` |
| Theorem 5.2, exact case. Lower bound from the first cut | [FixedExact](../lean/FixedExact.lean#L138) | `CycleComparison.Fixed.one_cut` |
| Theorem 5.2, exact case. Lower bound using the larger width | [FixedExact](../lean/FixedExact.lean#L142) | `CycleComparison.Fixed.required` |
| Theorem 5.2, exact case. Value of one term comparing two blocks and a fixed pair | [FixedExact](../lean/FixedExact.lean#L160) | `CycleComparison.Fixed.route_eval` |
| Theorem 5.2, exact case. Exact representation by summing the routed terms | [FixedExact](../lean/FixedExact.lean#L171) | `CycleComparison.Fixed.solved_route` |
| Theorem 5.2, exact case. Each routed term has binary entries with a single factor of one half | [FixedExact](../lean/FixedExact.lean#L178) | `CycleComparison.Fixed.route_binary` |
| Theorem 5.2, exact case. Rotation preserves the construction with one half per term | [FixedExact](../lean/FixedExact.lean#L183) | `CycleComparison.Fixed.Bits.swap` |
| Theorem 5.2, exact case. Count when the first width is at least the second | [FixedExact](../lean/FixedExact.lean#L203) | `CycleComparison.Fixed.route_count` |
| Theorem 5.2(2). Rotation preserves the error and coefficient bounds | [FixedPacking](../lean/FixedPacking.lean#L32) | `CycleComparison.Fixed.Approx.swap` |
| Theorem 5.2(2). Four local factors for the ratio of powers | [FixedPacking](../lean/FixedPacking.lean#L60) | `CycleComparison.Fixed.digit_split` |
| Theorem 5.2(2). Value after the path and prefix tests | [FixedPacking](../lean/FixedPacking.lean#L67) | `CycleComparison.Fixed.packed_eval` |
| Theorem 5.2(2). Congruence or small error for the three suffix comparisons | [FixedPacking](../lean/FixedPacking.lean#L87) | `CycleComparison.Fixed.digit_spec` |
| Theorem 5.2(2). Coefficient bounds for each local array | [FixedPacking](../lean/FixedPacking.lean#L103) | `CycleComparison.Fixed.pack_bounds` |
| Theorem 5.2(2). Modular error of the sum for arbitrary finite split alphabets | [FixedPacking](../lean/FixedPacking.lean#L122) | `CycleComparison.Fixed.pack_error` |
| Theorem 5.2(2). Term count when the first width is at least the second | [FixedPacking](../lean/FixedPacking.lean#L164) | `CycleComparison.Fixed.packed_count` |
| Section 6. Assembly of the OpenAI obstruction to the crossing rule | [OpenAICrossing](../lean/OpenAICrossing.lean#L24) | `CycleComparison.openai_noCrossing` |
| Section 6. Assembly of the asymptotic robust obstruction | [OpenAIRobust](../lean/OpenAIRobust.lean#L14) | `CycleComparison.openai_robust` |
| Theorem 2.2(3). Exact identity for the rounded and scaled contraction | [RealCycle](../lean/RealCycle.lean#L51) | `CycleComparison.Diamond.RealTerm.trunc_price_identity` |
| Theorem 2.2(3). Rounding error in one contraction | [RealCycle](../lean/RealCycle.lean#L61) | `CycleComparison.Diamond.RealTerm.approx_bound` |
| Theorem 2.2(3). Combined scaled error over all terms | [RealCycle](../lean/RealCycle.lean#L85) | `CycleComparison.Diamond.RealTerm.all_errors` |
| Theorem 2.2(3). Combining the two pointwise errors | [RealCycleBound](../lean/RealCycleBound.lean#L15) | `CycleComparison.Diamond.scale_six` |
| Theorem 2.2(3). Rounding a nonnegative magnitude on the binary grid | [RealRounding](../lean/RealRounding.lean#L21) | `CycleComparison.Diamond.Round.floor_aux` |
| Theorem 2.2(3). Rounding toward zero controls magnitude and absolute error | [RealRounding](../lean/RealRounding.lean#L34) | `CycleComparison.Diamond.Round.bounds` |
| Theorem 2.2(3). Error of a product of four rounded factors | [RealRounding](../lean/RealRounding.lean#L60) | `CycleComparison.Diamond.Round.prod_bound` |
| Theorem 4.1. First absolute moment of a real standard Gaussian in the width normalization | [TerminalWidth](../lean/TerminalWidth.lean#L27) | `CycleComparison.Optimum.normal_abs` |
| Theorem 4.1. The expected absolute projection is proportional to the length of the projected vector | [TerminalWidth](../lean/TerminalWidth.lean#L51) | `CycleComparison.Optimum.projection` |
| Theorem 4.1. Positivity of the maximum of the three candidate constants | [TerminalBound](../lean/TerminalBound.lean#L84) | `CycleComparison.Optimum.sharp_pos` |
| Theorem 4.1. Scalar bound using the split endpoints, the diagonal norm inequality and the lower bound on width | [TerminalBound](../lean/TerminalBound.lean#L88) | `CycleComparison.Optimum.cost_bound` |
| Theorem 4.1. Upper bound for every placement of positive width in any finite dimension | [TerminalBound](../lean/TerminalBound.lean#L124) | `CycleComparison.Optimum.ratio_le` |
| Theorem 4.2. The sum of the two arc bounds controls the depth of a full period | [LinePath](../lean/LinePath.lean#L204) | `CycleComparison.Line.depth_sum` |
| Theorem 4.2. The affine family of upper bounds for the normalized objective in (4.3) | [LinePath](../lean/LinePath.lean#L244) | `CycleComparison.Line.cost_line` |
| Theorem 4.2. The odd denominator selected by (4.2) is in the permitted range | [LineBound](../lean/LineBound.lean#L39) | `CycleComparison.Line.crossing.allowed_odd` |
| Theorem 4.2. The two adjacent affine bounds control all normalized placements | [LineBound](../lean/LineBound.lean#L81) | `CycleComparison.Line.line_le` |
| Theorem 4.2. Antipodal values of the reflected staircase sum to one | [LineRealizer](../lean/LineRealizer.lean#L69) | `CycleComparison.Line.opposite` |
| Theorem 4.2. The reflected staircase satisfies the step constraints and attains its largest step | [LineRealizer](../lean/LineRealizer.lean#L118) | `CycleComparison.Line.admissible` |
| Theorem 4.2. Sum of the depths on the first half of the odd staircase | [LineRealizer](../lean/LineRealizer.lean#L185) | `CycleComparison.Line.stair_cost` |
| Theorem 4.2. Each antipodal interval of the staircase contains one half | [LineRealizer](../lean/LineRealizer.lean#L214) | `CycleComparison.Line.concurrent` |
| Theorem 4.2. Attainment and the optimal bound after normalizing the range | [LineRealizer](../lean/LineRealizer.lean#L244) | `CycleComparison.Line.line_optimum` |
| Theorem 4.2. Equivalence of the step count and the ceiling bound on the denominator | [LineGeometry](../lean/LineGeometry.lean#L75) | `CycleComparison.Line.allowed_iff` |
| Theorem 4.2. Passage from an arbitrary nonconstant range to the normalized upper bound | [LineGeometry](../lean/LineGeometry.lean#L87) | `CycleComparison.Line.original_le` |
| Section 5. The cut across the edges of width v gives a lower bound when v ≤ N. | [FixedExact](../lean/FixedExact.lean#L131) | `CycleComparison.Fixed.general_cut` |
| Section 5. Route two v-bit blocks for v ≤ u and 2v ≤ N. | [FixedExact](../lean/FixedExact.lean#L190) | `CycleComparison.Fixed.route_wide` |
| Section 5. The cut at the smaller width applies as soon as min(u,v) ≤ N. | [FixedExact](../lean/FixedExact.lean#L206) | `CycleComparison.Fixed.wide_cut` |
| Section 5. If N exceeds u+v, then 2^(2 max(u,v)) terms do not suffice at zero error. | [FixedExact](../lean/FixedExact.lean#L228) | `CycleComparison.Fixed.wider_impossible` |
| Section 5. Prefix construction with v ≤ u, 2v ≤ N and any positive precision. | [FixedPacking](../lean/FixedPacking.lean#L143) | `CycleComparison.Fixed.wide_pack_count` |
| Section 3. Addition of vertex indices is multiplication on the unit circle. | [PolygonChords](../lean/PolygonChords.lean#L30) | `CycleComparison.Polygon.vertex_add` |
| Section 3. Each complex vertex has norm one. | [PolygonChords](../lean/PolygonChords.lean#L34) | `CycleComparison.Polygon.unit_vertex` |
| Section 3. Trigonometric coordinates of a vertex. | [PolygonChords](../lean/PolygonChords.lean#L37) | `CycleComparison.Polygon.vertex_view` |
| Section 3. The step angle lies strictly between zero and π for m ≥ 2. | [PolygonChords](../lean/PolygonChords.lean#L41) | `CycleComparison.Polygon.angle_bounds` |
| Section 3. A half-turn consists of m steps. | [PolygonChords](../lean/PolygonChords.lean#L46) | `CycleComparison.Polygon.half_turn` |
| Section 3. Antipodal vertices are negatives of one another. | [PolygonChords](../lean/PolygonChords.lean#L51) | `CycleComparison.Polygon.opposite` |
| Section 3. The vertices repeat after 2m steps. | [PolygonChords](../lean/PolygonChords.lean#L56) | `CycleComparison.Polygon.periodic` |
| Section 3. The chord half-angle lies in [0,π/2]. | [PolygonChords](../lean/PolygonChords.lean#L59) | `CycleComparison.Polygon.half_angle` |
| Section 3. Chord length for a step of r ≤ m. | [PolygonChords](../lean/PolygonChords.lean#L68) | `CycleComparison.Polygon.chord` |
| Section 3. Every permitted edge satisfies the chord bound and some edge attains it. | [PolygonChords](../lean/PolygonChords.lean#L89) | `CycleComparison.Polygon.wire_bound` |
| Section 3. The sum of the m antipodal distances is 2m. | [PolygonChords](../lean/PolygonChords.lean#L106) | `CycleComparison.Polygon.opposite_demand` |
| Section 3. Shifting an edge rotates its vector. | [PolygonProjection](../lean/PolygonProjection.lean#L24) | `CycleComparison.Polygon.edge_turn` |
| Section 3. Opposite edges are negatives. | [PolygonProjection](../lean/PolygonProjection.lean#L28) | `CycleComparison.Polygon.edge_opposite` |
| Section 3. Sine-weighted expression for the intermediate edges of a half-turn. | [PolygonProjection](../lean/PolygonProjection.lean#L43) | `CycleComparison.Polygon.edge_cone` |
| Section 3. Projections decrease weakly on the half-turn starting at a maximizer. | [PolygonProjection](../lean/PolygonProjection.lean#L50) | `CycleComparison.Polygon.descending` |
| Section 3. Reduction of a vertex index modulo 2m. | [PolygonWidth](../lean/PolygonWidth.lean#L28) | `CycleComparison.Polygon.vertex_mod` |
| Section 3. A vertex attains the support in every direction. | [PolygonWidth](../lean/PolygonWidth.lean#L38) | `CycleComparison.Polygon.maximizing` |
| Section 3. Integrated support in the stated normalization equals the sum of the lengths of the first m edges. | [PolygonWidth](../lean/PolygonWidth.lean#L79) | `CycleComparison.Polygon.edge_sum` |
| Section 3. Strict positivity of the Gaussian width. | [PolygonWidth](../lean/PolygonWidth.lean#L103) | `CycleComparison.Polygon.width_pos` |
| Theorem 4.3. The folded placement attains precisely the six levels j/5 with 0 ≤ j ≤ 5 for m > 8r and r > 0. | [PolygonGeometry](../lean/PolygonGeometry.lean#L41) | `CycleComparison.Polygon.six_levels` |
| Theorem 4.3. A positive-width line placement realizes the coefficient V₅ on those six levels. | [PolygonGeometry](../lean/PolygonGeometry.lean#L66) | `CycleComparison.Polygon.six_line` |

## Statements outside the comparison

| Passage | Evidence and limits |
| --- | --- |
| Section 1, relationship to MathOverflow 519718 | The two translations are formal proofs. The broader comparison of the Diophantine arguments is a question about two theories, beyond this equivalence. |
| Section 2, equations (2.1) to (2.3) and Lemma 2.1 | The paper uses the modular approximation theorem of OpenAI and the Frobenius norm. The formal proof of Theorem 2.2 uses the robust obstruction with an absolute sum as explained in Section 6. It does not prove this particular finite inequality or entropy estimate. |
| Theorem 3.1 and its refinement by individual costs | The arbitrary graph, restricted output alphabet, individual costs and explicit entropy loss are treated on paper. Lean rounds real arrays on the four-cycle in the regime of Theorem 2.2(3). |
| Section 3, equation (3.5) and Corollary 3.2 | The Gaussian width, largest allowed chord and normalized polygon objective are proved in Lean. The finite term bound in (3.5) and both square tests at N ≥ 200 use the paper estimate. Python checks the initial constants. |
| Proposition 5.1 | The tradeoff when the graph may vary, including the consequence for the necessary coefficient bound, uses the finite estimate. |
| Theorem 5.2(1) | The lower bound at positive error uses the finite spectral estimate. The Lean rank theorem is for zero error. |
| Corollary 5.3 | The lower bound at positive error and the optimization of the prefix length for a prescribed height are on paper, including the balanced limit. |
| Theorem 5.4 | The exact cut bound, its attainment for the stated divisibility and parity, and both assertions at positive error concern a fixed power of a cycle. The Lean proofs in Section 5 are for the square with opposite sides of equal width. |

## Sources of the two tests

The five [definitions](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L11-L30) used here include the variable target in Definition 2. The [next definition](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L32-L34) uses half the indicator at all widths. These two predicates use different sequences of targets and errors. See the [proof outline](proof-outline.md) for the quantifiers.

In the [OpenAI definitions](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean#L28-L81), the class NoCrossing has one field asserting the negation of CrossingRule. Theorem 1.1 states the equivalence with this negation. The sentence in Section 6 asserting the actual dyadic lower bound also needs the proof of the obstruction.

The fixed-width terms in [FixedExact](../lean/FixedExact.lean) sum over both horizontal and both vertical indices. The construction for positive error uses arbitrary bijections between alphabets of the right sizes. Their choice only relabels strings. Both sides of each equality use the same bijection. In the paper the blocks are contiguous for ease of reading.

[Verification record](../verification/README.md) · [Reproduction guide](reproducibility.md)
