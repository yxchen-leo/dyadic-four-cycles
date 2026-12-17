import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing
import Mathlib.Basic.Sign.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr

/- The five declarations below reproduce lines 11--30 of
   AndrewVSutherland/alpoge-anon-claude@91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14
   projects/11-abc-roth-subspace-class-groups/src/P/Framework/TensorValuations/
   DyadicCycleApproximation/DyadicFourCycleTable.lean.
   The declarations are used as targets, with no upstream proof imported.
   Original project attributed to Levent Alpöge, an anonymous collaborator and Claude.
   Imports have been narrowed to the relevant portions of Mathlib. -/
namespace ArithmeticProofFramework

def oppositePairIndicator (N : ℕ) (x : Fin 4 → Fin (2 ^ N)) : ℤ :=
  if x 0 = x 2 ∧ x 1 = x 3 then 1 else 0

structure DyadicFourCycleTable (N : ℕ) where
  p : ℕ
  hp : p ≤ N
  h : ℕ
  table : Fin 4 → Fin (2 ^ N) → Fin (2 ^ p) → Fin (2 ^ (N - p)) → SignType

noncomputable def DyadicFourCycleTable.contract {N : ℕ} (t : DyadicFourCycleTable N) (x : Fin 4 → Fin (2 ^ N)) : ℝ :=
  (∑ hAbel, ∑ i₂₃, ∑ signType_10, ∑ signType_9, (t.table 0 (x 0) hAbel signType_10 : ℝ) * (t.table 1 (x 1) hAbel signType_9 : ℝ) *
    (t.table 2 (x 2) i₂₃ signType_9 : ℝ) * (t.table 3 (x 3) i₂₃ signType_10 : ℝ)) / 2 ^ t.h

def HasDyadicCycleApproximation (N J : ℕ) (θ acc : ℝ) : Prop :=
  ∃ (t : Fin J → DyadicFourCycleTable N) (Z : (Fin 4 → Fin (2 ^ N)) → ℤ), ∀ x,
    |θ * oppositePairIndicator N x - ∑ j, (t j).contract x - Z x| ≤ acc

def DyadicCycleLowerBound : Prop :=
  ∃ (δ : ℝ) (C : ℕ), 0 < δ ∧ ∃ᶠ N : ℕ in Filter.atTop, ∀ J : ℕ, (J : ℝ) ≤ 2 ^ (δ * N) →
    ¬ HasDyadicCycleApproximation N J (1 / 2 ^ (C * N)) (1 / 2 ^ (2 * C * N))


end ArithmeticProofFramework
