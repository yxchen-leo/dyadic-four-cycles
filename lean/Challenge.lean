module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Basic.Real.Basic
public import Mathlib.Basic.Sign.Basic
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Fintype.Pi

@[expose] public section
/-!
Four-cycle approximation. The two formal obstruction statements are
compared directly. The first is OpenAI's PatchCrossing interface. The
second is the five definitions from the readable edition of the
Alpöge–Anonymous–Claude project. Both retain the original quantifiers.
See NOTICE and lean/ALPOGE-NOTICE.txt for attribution. The remaining
definitions give the asymptotic rates and the fixed-split problems.
No module from the solution is imported.
-/

noncomputable section

open Filter

namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal

namespace Crossing

/-- Colors of a wire of bit width `w`. -/
abbrev Label (w : ℕ) := Fin (2 ^ w)

/-- A local array at one terminal, meeting internal wires of widths `u` and `v`. -/
abbrev Table (w u v : ℕ) := Label w → Label u → Label v → ℤ

/-- One summand of a wire replacement. -/
structure Term (w : ℕ) where
  u : ℕ
  v : ℕ
  width : u + v ≤ w
  t₁ : Table w u v
  t₂ : Table w u v
  t₃ : Table w u v
  t₄ : Table w u v
  e : ℤ

/-- Contract around the square 1-2-3-4. -/
def Term.contract {w} (t : Term w) (x₁ x₂ x₃ x₄ : Label w) : ℤ :=
  ∑ i, ∑ j, ∑ a, ∑ b,
    t.t₁ x₁ i b * t.t₂ x₂ i a * t.t₃ x₃ j a * t.t₄ x₄ j b

/-- Exponential bound with rate `C` on the heights used in this replacement. -/
def Term.Small {w} (t : Term w) (C : ℕ) : Prop :=
  |t.e| ≤ (C * w : ℕ) ∧
  (∀ x i a, |t.t₁ x i a| ≤ 2 ^ (C * w)) ∧
  (∀ x i a, |t.t₂ x i a| ≤ 2 ^ (C * w)) ∧
  (∀ x i a, |t.t₃ x i a| ≤ 2 ^ (C * w)) ∧
  (∀ x i a, |t.t₄ x i a| ≤ 2 ^ (C * w))

end Crossing

open Crossing

/-- Asymptotically at all widths, one can resolve a crossing at any
precision rate `A` and (positive) term count exponent `1/D`. The height
rate `C` is allowed to depend on both. -/
def CrossingRule : Prop :=
  ∀ A D : ℕ, 0 < D → ∃ C : ℕ, ∀ᶠ w : ℕ in atTop,
    ∃ (r : ℕ) (t : Fin r → Term w),
      r ≤ 2 ^ (w / D) ∧
      (∀ i, (t i).Small C) ∧
      ∀ x₁ x₂ x₃ x₄ : Label w, ∃ z : ℤ,
        |(if x₁ = x₃ ∧ x₂ = x₄ then (1 : ℝ) else 0)
         - (∑ i, (2 : ℝ) ^ (t i).e * ↑((t i).contract x₁ x₂ x₃ x₄))
         - 2 ^ (A * w) * z| ≤ (2 ^ (A * w))⁻¹

class NoCrossing : Prop where
  impossible : ¬ CrossingRule

end OAI.NumberTheory.Transcendence.Tensor.Diagonal

end

/- The same elementary witnesses are needed in several definitions.
Name them so that the statement and proof exports agree even when Lean
would otherwise cache a numeral proof under an earlier definition.
These instances are in scope only in the indicated definitions. -/
namespace CycleComparison.Numerals

scoped instance two : Nat.AtLeastTwo 2 := ⟨Nat.le_refl 2⟩
scoped instance four : NeZero (4 : ℕ) := ⟨Nat.succ_ne_zero 3⟩

end CycleComparison.Numerals

section
open scoped CycleComparison.Numerals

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

end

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

noncomputable section

namespace CycleComparison

abbrev Pick (k : ℕ) := Fin (k+1) × Fin (k+1) × Fin (k+1) × Fin (k+1)
abbrev Pieces (N J C : ℕ) := Fin J × Pick (C*N)

theorem exists_digits (k : ℕ) (z : ℤ) (h : |z| ≤ 2^k) :
    ∃ a : Fin (k+1) → SignType, z = ∑ i, 2^i.val * (a i : ℤ) := by
  sorry

theorem pieces (N J C : ℕ) : Fintype.card (Pieces N J C) = J * (C*N+1)^4 := by
  sorry

theorem size_loss {δ : ℝ} (hδ : 0 < δ) {D : ℕ} (hD : 0 < D)
    (hc : 1/(D:ℝ) < δ/2) (C : ℕ) :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, j ≤ 2^(n/D) →
      (Fintype.card (Pieces n j C):ℝ) ≤ (2:ℝ)^(δ*n) := by
  sorry

end CycleComparison

namespace CycleComparison.Diamond

open OAI.NumberTheory.Transcendence.Tensor.Diagonal.Crossing

section
open scoped CycleComparison.Numerals

/-- Only the denominator is controlled. No upper height bound is put on the
integer tables or on the numerator part of a dyadic coefficient. -/
def Resolves (n j K v : ℕ) : Prop :=
  ∃ t : Fin j → Term n, (∀ i, -((K*n:ℕ):ℤ) ≤ (t i).e) ∧
  ∀ a₀ a₁ a₂ a₃ : Label n, ∃ z : ℤ,
    |(if a₀ = a₂ ∧ a₁ = a₃ then (1:ℝ) else 0)
       - (∑ i, (2:ℝ)^(t i).e * ((t i).contract a₀ a₁ a₂ a₃ : ℤ))
       - 2^(v*n)*(z:ℝ)| ≤ (2^(5*n):ℝ)⁻¹

/-- Four real local arrays. A scalar weight can be included in the first array. -/
structure RealTerm (n : ℕ) where
  u : ℕ
  v : ℕ
  width : u + v ≤ n
  table : Fin 4 → Label n → Label u → Label v → ℝ

namespace RealTerm
variable {n j : ℕ}

def raw (t : RealTerm n) (x y z w : Label n) : ℝ :=
  ∑ i, ∑ k, ∑ r, ∑ l,
    t.table 0 x i l * t.table 1 y i r * t.table 2 z k r * t.table 3 w k l

def Bounded (t : RealTerm n) (B : ℕ) : Prop :=
  ∀ a x i r, |t.table a x i r| ≤ 2^(B*n)

end RealTerm

/-- Approximation with arbitrary real four-cycle tables, with exponential entry bound.
The integer ambiguity can depend arbitrarily on the four external arguments. -/
def RealApprox (n j C B : ℕ) : Prop :=
  ∃ t : Fin j → RealTerm n, (∀ i, (t i).Bounded B) ∧
    ∀ x y z w : Label n, ∃ k : ℤ,
      |(1 / 2^(C*n)) * (if x=z ∧ y=w then (1:ℝ) else 0)
        - (∑ i, (t i).raw x y z w) - k| ≤ 1/2^(C*n+6*n)

end

theorem gap {δ : ℝ} (hd : δ < Real.sqrt 2 - 1) :
    0 < 4 - 2 * Real.sqrt 2 * (1+δ) := by
  sorry

theorem no_resolves {δ : ℝ} (hδ : 0 ≤ δ) (hd : δ < Real.sqrt 2 - 1)
    (K v : ℕ) (hv : 0 < v) :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, (j:ℝ) ≤ (2:ℝ)^(δ*n) → ¬ Resolves n j K v := by
  sorry

theorem two_fifths :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, (j:ℝ) ≤ (2:ℝ)^((2/5:ℝ)*n) →
      ¬ HasDyadicCycleApproximation n j (1 / 2 ^ (6*n)) (1 / 2 ^ (2*6*n)) := by
  sorry

theorem real_rate {δ : ℝ} (hδ : 0 ≤ δ) (hd : δ < Real.sqrt 2 - 1)
    (B C : ℕ) (hC : 0 < C) :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, (j:ℝ) ≤ (2:ℝ)^(δ*n) → ¬ RealApprox n j C B := by
  sorry

end CycleComparison.Diamond

namespace CycleComparison.Fixed
open Matrix

variable {X U V : Type} [Fintype X] [DecidableEq X] [Fintype U] [Fintype V] {j : ℕ}

section
open scoped CycleComparison.Numerals

/-- Four local real arrays, with no simultaneous bound on their heights. -/
structure Term (X U V : Type) where
  a : X → U → V → ℝ
  b : X → U → V → ℝ
  c : X → U → V → ℝ
  d : X → U → V → ℝ

def Term.eval (t : Term X U V) (x y z w : X) : ℝ :=
  ∑ i : U × U, ∑ r : V × V,
    t.a x i.1 r.2 * t.b y i.1 r.1 * t.c z i.2 r.1 * t.d w i.2 r.2

/-- Entrywise equality modulo one to half the crossing tensor. -/
def Exact (t : Fin j → Term X U V) : Prop :=
  ∀ x y z w : X, ∃ c : ℤ, ∑ l, (t l).eval x y z w =
    (if x = z ∧ y = w then (1:ℝ) / 2 else 0) + c

abbrev Word (n : ℕ) := Fin (2 ^ n)

def Attain (n u v j : ℕ) : Prop :=
  ∃ t : Fin j → Term (Word n) (Word u) (Word v), Exact t

/-- At each site the only nonzero entry allowed is a fixed amplitude.
One site carries 1/2 and each of the other three carries 1. -/
def Term.Binary (t : Term X U V) : Prop :=
  ∃ a b c d : ℝ, (a = 1 ∨ a = 1/2) ∧ (b = 1 ∨ b = 1/2) ∧
    (c = 1 ∨ c = 1/2) ∧ (d = 1 ∨ d = 1/2) ∧ a * b * c * d = 1/2 ∧
    ∀ x i r, (t.a x i r = 0 ∨ t.a x i r = a) ∧
      (t.b x i r = 0 ∨ t.b x i r = b) ∧
      (t.c x i r = 0 ∨ t.c x i r = c) ∧
      (t.d x i r = 0 ∨ t.d x i r = d)

def Bits (n u v j : ℕ) : Prop :=
  ∃ t : Fin j → Term (Word n) (Word u) (Word v), Exact t ∧ ∀ i, (t i).Binary

def Term.Bounded (t : Term X U V) (b : ℕ) : Prop :=
  ∀ x i r, |t.a x i r| ≤ 2^b ∧ |t.b x i r| ≤ 2^b ∧
    |t.c x i r| ≤ 2^b ∧ |t.d x i r| ≤ 2^b

/-- A fixed split, with an entry bound and error modulo one. -/
def Approx (n u v j b P : ℕ) : Prop :=
  ∃ t : Fin j → Term (Word n) (Word u) (Word v), (∀ i, (t i).Bounded b) ∧
    ∀ x y z w, ∃ c : ℤ, |(∑ l, (t l).eval x y z w) -
      (if x = z ∧ y = w then (1:ℝ) / 2 else 0) - c| ≤ 1 / 2^P

end

omit [Fintype U] [Fintype V] in
theorem rank_half (A : Matrix X X ℝ)
    (h : ∀ i k, ∃ c : ℤ, A i k = (if i = k then (1:ℝ) else 0) + 2 * c) :
    A.rank = Fintype.card X := by
  sorry

theorem construct (u v : ℕ) : Bits (u+v) u v (2^(2*max u v)) := by
  sorry

theorem optimal (u v : ℕ) :
    IsLeast {j | Attain (u+v) u v j} (2^(2*max u v)) := by
  sorry

theorem packed (u v f P : ℕ) (hf : f ≤ 2 * max u v) (hP : 0 < P) :
    Approx (u+v) u v (2^f) (P * (2^(2*max u v-f)-1)) P := by
  sorry

theorem single (u v P : ℕ) (hP : 0 < P) :
    Approx (u+v) u v 1 (P*(2^(2*max u v)-1)) P := by
  sorry

end CycleComparison.Fixed

end
