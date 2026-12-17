# Paper and Lean correspondence

[Paper](../output/pdf/FourCycles.pdf) · [Solution](../lean/Solution.lean) · [Axiom audit](../lean/Audit.lean) · [Rebuild log](../verification/lean.log)

## Reading the statement

[CycleStatements.lean](../lean/CycleStatements.lean) includes the exact five target declarations and imports the pinned OpenAI crossing interface. The first claim is an equivalence with the negation of `CrossingRule`. The actual obstruction is used separately for the unconditional lower bound. The formal rates have a strict upper endpoint. The checked real-coefficient result fixes the linear growth rate of the logarithmic entry bound.

Only the indicated application in Section 6 uses the comparison to deduce the lower bound from the original crossing obstruction. The quantitative estimates also use the upstream robust obstruction.

## Audited declarations

The first 3 rows give the public interface. The remaining rows identify declarations used to check the argument and examples.

| Paper or role | Module | Lean declaration |
|---|---|---|
| Theorem 1.1, conversion with the stated quantifiers | [Solution](../lean/Solution.lean) | `FourCyclesClaim.equivalence` |
| Section 6, derivation of the dyadic assertion from the existing obstruction | [Solution](../lean/Solution.lean) | `FourCyclesClaim.lowerBound` |
| Theorem 2.2 part 2, eventual dyadic bound for C at least six | [Solution](../lean/Solution.lean) | `FourCyclesClaim.rate` |
| Theorem 1.1 | [CycleEquivalence](../lean/CycleEquivalence.lean) | `CycleComparison.cycle_iff` |
| Section 6, consequence of the OpenAI obstruction | [CycleViaOpenAI](../lean/CycleViaOpenAI.lean) | `CycleComparison.cycle_lower_bound_via_openai` |
| Theorem 2.2, part 1 | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.no_resolves` |
| Theorem 2.2, part 2 | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.dyadic_rate` |
| Dyadic specialization | [DiamondBound](../lean/DiamondBound.lean) | `CycleComparison.Diamond.two_fifths` |
| Theorem 2.2, part 3 | [RealCycleBound](../lean/RealCycleBound.lean) | `CycleComparison.Diamond.real_rate` |

## Boundary of the formalization

The interface concerns one crossing test in the two formal developments. Explicit finite thresholds, arbitrary even cycles, optimal placements, and fixed-width height tradeoffs are paper proofs.

[Challenge.lean](../lean/Challenge.lean) is a specification with 3 intentional placeholders. The proof imports no such file. The type comparison reads the two compiled environments independently. See [reproduction instructions](reproducibility.md) for how to repeat it.
