# Four-cycle proofs

[Statements](Challenge.lean) · [Proof entry point](Solution.lean) · [Theorem map](../docs/theorem-map.md) · [Reproduction](../docs/reproducibility.md)

Theorem 1.1 and all three parts of Theorem 2.2 have Lean proofs. For Theorem 5.2 Lean proves the exact minimum for unrestricted real entries, its attainment with binary arrays and one half per term, and the positive-error construction for every positive precision. It also proves the dyadic lower bound from the existing OpenAI obstruction.

The finite spectral estimate, Lemma 2.1, Sections 3 and 4, Proposition 5.1, the positive-error lower bound in Theorem 5.2(1), Corollary 5.3 and Theorem 5.4 use paper proofs. The formal rate proof uses an asymptotic obstruction with a sum of absolute errors. The comparison concerns one crossing problem in the two developments.

## Checking the proof

Use Lean 4.35.0 and the [pinned Mathlib](lake-manifest.json) at revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. Starting in this directory, run

~~~sh
lake exe cache get
lake build Challenge Solution Audit
cd ..
python -B scripts/check_lean.py
~~~

[Challenge](Challenge.lean) imports only Mathlib. Its 15 placeholders specify the comparison statements. The solution imports no part of that module and has no proof placeholders. [Audit](Audit.lean) prints the axiom dependencies of these results and 70 more. See the [configuration](comparator.json) and the full [module inventory](audit.json).

## Reading the proofs

* [CycleNumerals](CycleNumerals.lean) supplies scoped witnesses for the numerals used across files. The question declares these independently, keeping its imports confined to Mathlib.
* [CycleStatements](CycleStatements.lean) adapts five [definitions](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/DyadicCycleApproximation/DyadicFourCycleTable.lean#L11-L30). The other test is defined in [PatchCrossing](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean#L28-L81). [CycleEquivalence](CycleEquivalence.lean) and [CycleLower](CycleLower.lean) convert the two tests without assuming either obstruction.
* [OpenAICrossing](OpenAICrossing.lean) supplies one obstruction and [CycleViaOpenAI](CycleViaOpenAI.lean) derives the other. [OpenAIRobust](OpenAIRobust.lean) supplies the input for [DiamondBound](DiamondBound.lean). [RealCycleBound](RealCycleBound.lean) extends the argument to bounded real arrays.
* [FixedExact](FixedExact.lean) defines the fixed split independently and proves a minimum by flattening and constructing a sum. [FixedPacking](FixedPacking.lean) gives the approximate construction for each prefix length.

## Local imports

The following table lists the 22 modules outside the OpenAI sources. The other 119 are in [upstream/OAI](upstream/OAI). See the [inventory and port notes](../verification/upstream.json), [attributions](../NOTICE) and [notice for the five definitions](ALPOGE-NOTICE.txt).

| Module | Direct imports |
| --- | --- |
| [Challenge](Challenge.lean) | `Mathlib.Algebra.BigOperators.Group.Finset.Basic`, `Mathlib.Algebra.Order.BigOperators.Group.Finset`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.Basic.Real.Basic`, `Mathlib.Basic.Sign.Basic`, `Mathlib.Data.Fintype.Basic`, `Mathlib.Data.Fintype.EquivFin`, `Mathlib.Data.Fintype.Prod`, `Mathlib.Data.ZMod.Basic`, `Mathlib.LinearAlgebra.Matrix.NonsingularInverse`, `Mathlib.LinearAlgebra.Matrix.Rank`, `Mathlib.Order.Filter.AtTopBot.Defs`, `Mathlib.Analysis.Real.Sqrt`, `Mathlib.Data.Fintype.Pi` |
| [CycleNumerals](CycleNumerals.lean) | `Mathlib.Basic.Real.Basic` |
| [FixedExact](FixedExact.lean) | `CycleNumerals`, `Mathlib.LinearAlgebra.Matrix.Rank`, `Mathlib.LinearAlgebra.Matrix.NonsingularInverse`, `Mathlib.Data.ZMod.Basic`, `Mathlib.Data.Fintype.EquivFin`, `Mathlib.Data.Fintype.Prod`, `Mathlib.Basic.Real.Basic`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.NormNum` |
| [CycleStatements](CycleStatements.lean) | `CycleNumerals`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing`, `Mathlib.Basic.Sign.Basic`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.Algebra.Order.BigOperators.Group.Finset`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.GCongr` |
| [FixedPacking](FixedPacking.lean) | `FixedExact`, `Mathlib.Logic.Equiv.Fin.Basic`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.Linarith` |
| [CycleDigits](CycleDigits.lean) | `CycleStatements` |
| [CycleLower](CycleLower.lean) | `CycleStatements` |
| [CycleExpansion](CycleExpansion.lean) | `CycleDigits` |
| [CycleEquivalence](CycleEquivalence.lean) | `CycleExpansion`, `CycleLower` |
| [DiamondGeometry](DiamondGeometry.lean) | `CycleLower`, `OAI.NumberTheory.Transcendence.Tensor.Robust.Spec`, `OAI.NumberTheory.Transcendence.Tensor.Price.Sums`, `OAI.NumberTheory.Transcendence.Tensor.Price.Width` |
| [DiamondPrice](DiamondPrice.lean) | `DiamondGeometry` |
| [OpenAICrossing](OpenAICrossing.lean) | `OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskPanel`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskRouting`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.Final`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarStep`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostSimulate`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorNumeric`, `OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorTree` |
| [CycleViaOpenAI](CycleViaOpenAI.lean) | `OpenAICrossing`, `CycleLower` |
| [OpenAIRobust](OpenAIRobust.lean) | `OpenAICrossing`, `OAI.NumberTheory.Transcendence.Tensor.Robust.Final`, `OAI.NumberTheory.Transcendence.Tensor.Tropical.Crossing`, `OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing`, `OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Kirsz` |
| [DiamondBound](DiamondBound.lean) | `DiamondPrice`, `OpenAIRobust` |
| [RealRounding](RealRounding.lean) | `DiamondBound` |
| [RealCycle](RealCycle.lean) | `RealRounding` |
| [RealCycleBound](RealCycleBound.lean) | `RealCycle` |
| [CycleAudit](CycleAudit.lean) | `RealCycleBound`, `CycleViaOpenAI`, `CycleEquivalence` |
| [FourCycles](FourCycles.lean) | `CycleAudit`, `FixedPacking` |
| [Solution](Solution.lean) | `FourCycles` |
| [Audit](Audit.lean) | `Solution` |
