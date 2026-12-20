module

public import CycleStatements

@[expose] public section
open ArithmeticProofFramework Filter
open OAI.NumberTheory.Transcendence.Tensor.Diagonal
open OAI.NumberTheory.Transcendence.Tensor.Diagonal.Crossing
open scoped BigOperators
noncomputable section
namespace CycleComparison
variable {N J : ℕ}

/-- A signed expansion uses k+1 digits, including the endpoints ±2^k. -/
lemma exists_digits (k : ℕ) (z : ℤ) (h : |z| ≤ 2^k) :
    ∃ a : Fin (k+1) → SignType, z = ∑ i, 2^i.val * (a i : ℤ) := by
  induction k generalizing z with
  | zero =>
    rw [pow_zero, abs_le] at h
    rcases (show z = -1 ∨ z = 0 ∨ z = 1 by omega) with rfl|rfl|rfl
    · exact ⟨fun _ => -1, by simp⟩
    · exact ⟨fun _ => 0, by simp⟩
    · exact ⟨fun _ => 1, by simp⟩
  | succ k ih =>
    rw [pow_succ, abs_le] at h
    obtain ⟨b,hb⟩ := ih (z/2) (by rw [abs_le]; omega)
    let d : SignType := if z%2=0 then 0 else 1
    have hd : (d:ℤ) = z%2 := by
      unfold d
      split <;> simp <;> omega
    refine ⟨Fin.cons d b, ?_⟩
    rw [Fin.sum_univ_succ]
    simp only [Fin.cons_zero,Fin.cons_succ,Fin.val_zero,pow_zero,one_mul,hd,
      Fin.val_succ,pow_succ',mul_assoc,← Finset.mul_sum,← hb]
    omega

def digit (k : ℕ) (z : ℤ) : Fin (k+1) → SignType :=
  if h : |z| ≤ 2^k then (exists_digits k z h).choose else fun _ => 0

lemma digit_eq (k : ℕ) (z : ℤ) (h : |z| ≤ 2^k) :
    z = ∑ i, 2^i.val * (digit k z i : ℤ) := by
  simp only [digit,dite_eq_left h]
  exact (exists_digits k z h).choose_spec

abbrev Signs (N u v : ℕ) := Fin 4 → Label N → Label u → Label v → SignType

def evalSigns {u v : ℕ} (a : Signs N u v) (x : Fin 4 → Label N) : ℤ :=
  ∑ i, ∑ j, ∑ l, ∑ b,
    (a 0 (x 0) i b : ℤ) * (a 1 (x 1) i l : ℤ) *
      (a 2 (x 2) j l : ℤ) * (a 3 (x 3) j b : ℤ)

def extendByZero {v d : ℕ} (_hv : v ≤ d) (f : Label v → SignType)
    (b : Label d) : SignType :=
  if h : b.val < 2^v then f ⟨b.val, h⟩ else 0

variable {u v : ℕ}

lemma pad_signs (a : Signs N u v) (hu : u+v ≤ N)
    (x : Fin 4 → Label N) :
    evalSigns a x =
      evalSigns (v:=N-u) (fun i y j => extendByZero (by omega) (a i y j)) x := by
  have h : 2^v ≤ 2^(N-u) := Nat.pow_le_pow_right (by decide) (by omega)
  unfold evalSigns
  refine Fintype.sum_congr _ _ fun i => Fintype.sum_congr _ _ fun j => ?_
  refine Fintype.sum_of_injective _ (Fin.castLE_injective h) _ _ ?_ ?_
  · intro l hl
    have hn : ¬l.val < 2^v := fun f => hl ⟨⟨l.val,f⟩,rfl⟩
    simp [extendByZero, hn]
  · intro l
    simp only [extendByZero,Fin.val_castLE,l.isLt,dite_eq_left]
    refine Fintype.sum_of_injective _ (Fin.castLE_injective h) _ _ ?_ ?_
    · intro b hb
      have hn : ¬b.val < 2^v := fun f => hb ⟨⟨b.val,f⟩,rfl⟩
      simp [hn]
    · intro b
      simp

def signTerm (a : Signs N u v) (hu : u+v ≤ N) (e : ℤ) :
    DyadicFourCycleTable N where
  p := u
  hp := by omega
  h := (-e).toNat
  table i y j := extendByZero (by omega) (a i y j)

set_option maxHeartbeats 550000 in
lemma sign_eval (a : Signs N u v) (hu : u+v ≤ N) (e : ℤ)
    (x : Fin 4 → Label N) :
    (signTerm a hu e).contract x = (evalSigns a x : ℝ) / 2^(-e).toNat := by
  rw [pad_signs a hu]
  simp only [DyadicFourCycleTable.contract, signTerm, evalSigns, Int.cast_sum, Int.cast_mul,
    SignType.intCast_cast]
  refine congrArg (fun r : ℝ => r / (2:ℝ)^(-e).toNat) ?_
  refine Fintype.sum_congr _ _ fun i => Fintype.sum_congr _ _ fun j => ?_
  exact Finset.sum_comm

lemma mod_sign (a : Signs N u v) (hu : u+v ≤ N) (e : ℤ)
    (x : Fin 4 → Label N) :
    ∃ z : ℤ, (2:ℝ)^e * (evalSigns a x : ℝ) = (signTerm a hu e).contract x + z := by
  rw [sign_eval]
  rcases le_total 0 e with he|he
  · refine ⟨(2^e.toNat-1)*evalSigns a x, ?_⟩
    have h1 : (-e).toNat = 0 := by omega
    rw [h1, pow_zero, div_one, ← Int.toNat_of_nonneg he, zpow_natCast]
    push_cast
    simp only [Int.toNat_natCast]
    ring
  · refine ⟨0, ?_⟩
    rw [Int.cast_zero, add_zero, ← zpow_natCast, Int.toNat_of_nonneg (by omega : 0 ≤ -e),
      zpow_neg, div_inv_eq_mul,mul_comm]

abbrev Pick (k : ℕ) := Fin (k+1) × Fin (k+1) × Fin (k+1) × Fin (k+1)
def weight {k : ℕ} (d : Pick k) : ℕ := d.1.val + d.2.1.val + d.2.2.1.val + d.2.2.2.val

lemma pick_card (k : ℕ) : Fintype.card (Pick k) = (k+1)^4 := by
  simp only [Pick, Fintype.card_prod, Fintype.card_fin]
  ring

theorem product_digits {k : ℕ} {A B C D : ℤ}
    (ha : |A| ≤ 2^k) (hb : |B| ≤ 2^k) (hc : |C| ≤ 2^k) (hd : |D| ≤ 2^k) :
    A * B * C * D =
      ∑ d : Pick k, 2^(weight d) *
      ((digit k A d.1:ℤ) * (digit k B d.2.1:ℤ) *
       (digit k C d.2.2.1:ℤ) * (digit k D d.2.2.2:ℤ)) := by
  calc
    _ = (∑ i, 2^i.val * (digit k A i : ℤ)) *
        ((∑ i, 2^i.val * (digit k B i : ℤ)) *
        ((∑ i, 2^i.val * (digit k C i : ℤ)) *
         (∑ i, 2^i.val * (digit k D i : ℤ)))) := by
          rw [← digit_eq k A ha, ← digit_eq k B hb, ← digit_eq k C hc, ← digit_eq k D hd]
          ring
    _ = _ := by
      simp only [Pick, Fintype.sum_prod_type, Finset.sum_mul]
      simp only [Finset.mul_sum]
      iterate 4
        refine Fintype.sum_congr _ _ fun i => ?_
      simp only [weight, pow_add]
      ring

end CycleComparison
end
