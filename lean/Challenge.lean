import CycleStatements

open ArithmeticProofFramework
open OAI.NumberTheory.Transcendence.Tensor.Diagonal
open Filter

set_option autoImplicit false

/- Specification only. Placeholder proofs are deliberate. Never imported by Solution. -/
namespace FourCyclesClaim

theorem equivalence :
    DyadicCycleLowerBound ↔ ¬ OAI.NumberTheory.Transcendence.Tensor.Diagonal.CrossingRule := by
  sorry

theorem lowerBound :
    DyadicCycleLowerBound := by
  sorry

theorem rate {δ : ℝ} (hδ : 0 ≤ δ) (hd : δ < Real.sqrt 2 - 1) {C : ℕ} (hC : 6 ≤ C) :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, (j:ℝ) ≤ (2:ℝ)^(δ*n) →
      ¬ HasDyadicCycleApproximation n j (1 / 2 ^ (C*n)) (1 / 2 ^ (2*C*n)) := by
  sorry

end FourCyclesClaim
