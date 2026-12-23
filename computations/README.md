# Finite checks

Run the following command from the repository root or from the root of the extracted ancillary files, with Python 3.10 or later.

~~~sh
python -B scripts/check_computations.py
~~~

The driver runs [check.py](check.py) in an isolated interpreter and compares the output with [expected.txt](expected.txt). No external modules are required. The arithmetic uses integers and rational fractions.

| Test | Inputs and meaning |
| --- | --- |
| Corollary 3.2 and Proposition 5.1 | Check the starting inequalities at 200 and 24 and the numerical bounds used in the induction or ratio estimates. |
| Theorem 4.2 | Enumerate normalized configurations with one minimum at vertex zero and each possible integer denominator for 2 through 5 pairs and every allowed step. The total of 5,261 counts configurations across these cases, including all denominator choices. |
| Construction and cut counts | For 2 through 21 pairs, each step bound and every admissible denominator, check the displayed construction. Count the cuts crossed by each possible edge. For each proper divisor of the number of pairs also check the edge partition used in Theorem 5.4. |
| Theorem 4.3 | Enclose the polygon coefficient by rationals at every integer from 8r to 9r for each step bound from 1 to 20. The output lists the first number of pairs at which the line wins. |
| Placement table | Check the line maxima and displayed denominators. Bound pi using Machin's identity and alternating arctangent sums. At the rational endpoints for the angle, alternating sine sums bound the regular polygon coefficient. Check the rounding intervals of half a unit in the fourth decimal place and the 18-vertex coordinates. |
| Theorem 5.2 | For N equal to 1, 2 or 3 take P = N + d. Check all splits, prefix lengths and output tuples, rotating the larger width into the first position. Sum the internal path tests explicitly. The two prefix checks select at most one term. Compare its exact rational value with half the indicator modulo one. There are 101,728 tests, including the zero-length suffix. |
| Independent input length in Section 5 | For $(N,u,v)$ equal to $(0,0,1)$, $(1,0,0)$, $(2,1,2)$, $(3,1,1)$ and $(3,4,1)$, repeat the path and suffix calculation at $P=1$ and $P=5$. All 83,554 rational comparisons include a check on the size of each exponent. At a full prefix the result must equal the target exactly. |

The enumeration ranges over integer grids. The proof in [LinePath](../lean/LinePath.lean) applies directly to real placements without a grid assumption. The arithmetic checks cover the displayed instances and ranges only. The uniform bounds need the proofs in the paper and, where specified, the Lean development.
