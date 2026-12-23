# Proof outline

[Read the complete proofs](../output/pdf/FourCycles.pdf) · [Map to Lean](theorem-map.md)

## 1. Align the quantifiers

Section 1 compares a forbidden dyadic approximation at infinitely many sizes with a rule asserting eventual resolution at every requested accuracy. The conversions pad edge indices, expand integer entries into signed digits and control precision after rescaling. The sign of the equivalence matters. It is the *negation* of the resolution rule that matches the dyadic lower bound.

For comparison, here are the exact scales in the [readable source](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L11-L30) and its [next definition](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L32-L34).

| Statement | Target | Error modulo one | Quantifiers on widths |
| --- | --- | --- | --- |
| `DyadicCycleLowerBound` | $2^{-CN}Y$ | $2^{-2CN}$ | Some $\delta>0$ and natural $C$, infinitely many $N$, no approximation with $J\le 2^{\delta N}$ |
| `FilterAtTopCondition_5` | $Y/2$ | $2^{-CN}$ | The same order of quantifiers |

Each term has its own split $u_j+v_j=N$, sign entries and a nonnegative dyadic exponent $h_j$. In the [OpenAI rule](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean#L28-L81) the arrays are integers. For every precision rate $A$ and every positive integer $D$, one height rate $K$ must suffice at **all sufficiently large** widths. The target is $Y$ modulo $2^{AN}$ with error $2^{-AN}$ and $J\le 2^{\lfloor N/D\rfloor}$. The widths can sum to less than $N$. The entry bound is $2^{KN}$ and the signed exponent has absolute value at most $KN$.

Signed digit expansion uses at most $(KN+1)^4$ pieces per term. In the reverse direction, first fix $A,D$. Taking $C=A+1$ leaves room for truncation after scaling, and $\delta=1/(2D)$ absorbs the rounding in the term budget. This proves the equivalence for the first row. The separate [assembled obstruction](../lean/OpenAICrossing.lean) then gives the first row unconditionally.

## 2. Pass from the modular obstruction to rates

The wire cost is the product of distance and the binary logarithm of the alphabet size. The diamond has target cost $4N$ and cost at most $2\sqrt2 N$ per term. A shared index costs at most $2\sqrt2\log_2 J$. The resulting gap is positive for $0\le\delta\lt\sqrt2-1$. Section 2 uses a finite Frobenius error estimate. [The Lean argument](../lean/DiamondBound.lean) uses the absolute sum of the errors. For the pointwise error in part (1) it is at most $2^{4N}2^{-5N}=2^{-N}$.

## 3. Compare both scales at a finite width

Section 3 allows different graphs in the same sum. For $N\ge200$, Corollary 3.2 gives $J>2^{N/4}$ at error $2^{-2N}$ for either target $2^{-N}Y$ or $Y/2$. Sign tables are included by moving their weight into one array. This gives the first row with $C=1$ and the second with $C=2$, both with $\delta=1/4$. The finite bound is a paper result. The Lean rate in Theorem 2.2(2) uses $C\ge6$ and the first row only.

Theorem 4.1 optimizes the common bound on the cost of a term for a prescribed set of splits. Theorem 4.2 finds the best placement on a line for the corresponding cycle problem. The [arc estimate](../lean/LinePath.lean) controls arbitrary real positions. Two adjacent affine bounds give an odd denominator, and a [reflected staircase](../lean/LineRealizer.lean) attains the resulting value.

In Theorem 4.3 the staircase with denominator five is optimal in the range where the comparison can change. The difference between this line value and the polygon coefficient is strictly increasing there. An identity at a primitive root of unity would force an impossible sign after passing to a conjugate if the polygon coefficient were rational. These two facts give a [unique transition](../lean/PolygonThreshold.lean). This compares the leading coefficients, leaving the error terms and the graph bound in Section 3 separate.

## 4. Keep the widths fixed

The external alphabet of the original split has size $2^{u+v}$. With independent input length $N$, put $h=\min(u,v)$ and assume $N\ge2h$. The two paths check $2h$ of the $N$ bits of one diagonal. The remaining comparison has $d=(N-2h)+N$ bits. Thus the exact minimum is $2^d$. For the original split this is $2^{2\max(u,v)}$.

In [FixedExact](../lean/FixedExact.lean), the matrix of twice the sum across a cut is integral and congruent to the identity modulo two at zero error. Its determinant is odd. Two choices of cut give the exact lower bound. To attain it, send two blocks around the two paths joining opposite sites. An index enumerates every remaining pair of words.

[FixedPacking](../lean/FixedPacking.lean) compares prefixes explicitly and uses each suffix to form local powers of $2^P$. At unequal suffix values the product is either integral or at most $2^{-P-1}$. At equal suffixes it is one half. This works for every positive integer $P$. For the positive-error **lower** bound the paper assumes $P\ge N+d$ and rounds entries to use the finite spectral estimate. Corollary 5.3 also assumes $P=O(N)$. Theorem 5.4 fixes the graph and edge alphabets for all terms so a single cut applies to the entire sum.

## 5. Evaluate the regular polygon before comparing it with a line

Take the regular unit polygon with $2m$ vertices and $m\ge2$. Along a half-turn starting at a maximizing vertex the projection decreases weakly. Opposite edges have opposite projections, so the support is half the sum of absolute projections of the first $m$ edges. Integrate against the standard Gaussian and multiply by $\sqrt{2\pi}$. This gives the sum of those edge lengths, $2m\sin(\pi/(2m))$. For $r\le m$ the maximal $r$-step chord is attained, and the opposite distances sum to $2m$. These identities give the [normalized objective](../lean/PolygonWidth.lean) and its [comparison with actual line placements](../lean/PolygonGeometry.lean).

For $r>0$ and $r<m<M_r$ every positive-width line has a smaller normalized value. For $m\ge M_r$ a folded placement using all six values $j/5$ for $0\le j\le5$ gives a strictly larger value. The two coefficient formulas agree at $m=r\ge2$.

See the [finite checks](../computations/README.md) for the selected examples and [theorem map](theorem-map.md) for the exact formal coverage.
