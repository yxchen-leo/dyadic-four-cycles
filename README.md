# Four-cycle obstructions, edge widths and the size of local coefficients

**Chen Yanxi** · Lean 4.35.0 · [Release v1.1.0](https://github.com/yxchen-leo/dyadic-four-cycles/releases/tag/v1.1.0) · [Manuscript](https://github.com/yxchen-leo/dyadic-four-cycles/blob/9285d791983e9ab35c304d020b8d2735fb4d8f39/output/pdf/FourCycles.pdf) · [Complete development](https://github.com/yxchen-leo/dyadic-four-cycles/tree/9285d791983e9ab35c304d020b8d2735fb4d8f39)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/dyadic-four-cycles/blob/9285d791983e9ab35c304d020b8d2735fb4d8f39/docs/theorem-map.md)

Equivalence of the dyadic four-cycle lower bound with the negation of the crossing rule, three asymptotic obstructions and the exact minimum for a fixed split. At positive error the construction works for any prefix length and positive precision.

Theorem 1.1 compares one crossing test in two formal developments. It does not compare the complete Diophantine arguments in [MathOverflow 519718](https://mathoverflow.net/questions/519718). The formal rate in Theorem 2.2(2) uses a target depending on the width. The two explicit finite tests, including the additional fixed target, are on paper. The Lean proof for Theorem 5.2 includes the exact minimum and the upper construction for positive error. The positive-error lower bound, placement optima and results for arbitrary cycles rely on the written proofs.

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

The finite spectral estimate, Lemma 2.1, Sections 3 and 4, Proposition 5.1, the positive-error lower bound in Theorem 5.2(1), Corollary 5.3 and Theorem 5.4 use paper proofs. The formal rate proof uses an asymptotic obstruction with a sum of absolute errors. The comparison concerns one crossing problem in the two developments.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 15 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/9285d791983e9ab35c304d020b8d2735fb4d8f39/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/dyadic-four-cycles/blob/9285d791983e9ab35c304d020b8d2735fb4d8f39/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
