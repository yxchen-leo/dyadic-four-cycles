# Proof outline

[Read the complete proofs](../output/pdf/FourCycles.pdf) · [Map to Lean](theorem-map.md)

## 1. Align the quantifiers

Section 1 compares a forbidden dyadic approximation at infinitely many sizes with a rule asserting eventual resolution at every requested accuracy. The conversions pad edge indices, expand integer entries into signed digits and control precision after rescaling. The sign of the equivalence matters. It is the *negation* of the resolution rule that matches the dyadic lower bound.

## 2. Pass from the modular obstruction to rates

Price each edge by the Euclidean distance of its endpoints. A square placement gives a common charge valid for every split, even when each summand chooses its own widths. The modular approximation estimate controls the effect of error. Theorem 2.2 states three eventual impossibility results and keeps the allowed coefficient sizes explicit. The strict inequality $\delta<\sqrt2-1$ is essential to the rate statement.

## 3. Optimize the placements

Section 3 rounds and truncates with explicit constants. Corollary 3.2 gives two finite square tests starting at $N=200$. Section 4 solves the common cost optimization for four Euclidean terminals and the line optimization for even cycles. The claims concern the indicated geometric bounds.

## 4. Separate exact and approximate cost

With fixed widths the cut bound has a matching exact construction. Positive error permits packing digits of several terms into large real coefficients. Theorem 5.2 bounds this saving and Corollary 5.3 identifies the matching exponential rate under its precision assumptions. Theorem 5.4 treats a fixed graph.

## Numerical and finite checks

The tests cover 5,261 normalized line configurations, constructions and cut counts through 42 vertices, and 101,728 exact modular packing checks at sizes one through three. These finite checks do not establish the general rates. See [the code](../computations/check.py) and [the recorded output](../verification/computations.log).
