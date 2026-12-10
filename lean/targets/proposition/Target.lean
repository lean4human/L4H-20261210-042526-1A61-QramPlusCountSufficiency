import Mathlib

open Finset Matrix
open scoped BigOperators ComplexOrder

/-- The number of true addresses of a Boolean memory. -/
noncomputable def BohacQramCount.weight {n : ℕ} (f : Fin (2 ^ n) → Bool) : ℕ :=
  (Finset.univ.filter fun x => f x = true).card

/-- The uniform prior is supported on all memories of exactly this weight. -/
noncomputable def BohacQramCount.weightClass (n m : ℕ) : Finset (Fin (2 ^ n) → Bool) :=
  Finset.univ.filter fun f => BohacQramCount.weight f = m

/-- The normalized phase address state produced by one query. -/
noncomputable def BohacQramCount.addressState (n : ℕ) (f : Fin (2 ^ n) → Bool) : Fin (2 ^ n) → ℂ :=
  fun x => (-1 : ℂ) ^ (f x).toNat / (Real.sqrt (2 ^ n) : ℂ)

/-- The all-plus address state. -/
noncomputable def BohacQramCount.plusState (n : ℕ) : Fin (2 ^ n) → ℂ := BohacQramCount.addressState n (fun _ => false)

/-- The induced state of copies of the same uniformly sampled exact-weight memory. -/
noncomputable def BohacQramCount.copyState (n t m : ℕ) :
    Matrix (Fin t → Fin (2 ^ n)) (Fin t → Fin (2 ^ n)) ℂ :=
  (1 / (BohacQramCount.weightClass n m).card : ℂ) •
    ∑ f ∈ BohacQramCount.weightClass n m, Matrix.of fun x y =>
      ∏ i, BohacQramCount.addressState n f (x i) * star (BohacQramCount.addressState n f (y i))

/-- The single-register plus projector. -/
noncomputable def BohacQramCount.plusProj (n : ℕ) : Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) ℂ :=
  Matrix.vecMulVec (BohacQramCount.plusState n) (star (BohacQramCount.plusState n))

/-- The projector for exactly `k` plus outcomes in `t` registers. -/
noncomputable def BohacQramCount.countProj (n t k : ℕ) :
    Matrix (Fin t → Fin (2 ^ n)) (Fin t → Fin (2 ^ n)) ℂ :=
  ∑ s ∈ (Finset.univ : Finset (Fin t)).powersetCard k, Matrix.of fun x y =>
    ∏ i, (if i ∈ s then BohacQramCount.plusProj n else 1 - BohacQramCount.plusProj n) (x i) (y i)

/-- Equal-prior success, accepting the first weight with effect `e`. -/
noncomputable def BohacQramCount.successProb (n t m₀ m₁ : ℕ)
    (e : Matrix (Fin t → Fin (2 ^ n)) (Fin t → Fin (2 ^ n)) ℂ) : ℝ :=
  (1 / 2 : ℝ) * (Matrix.trace (BohacQramCount.copyState n t m₀ * e)).re +
    (1 / 2 : ℝ) * (Matrix.trace (BohacQramCount.copyState n t m₁ * (1 - e))).re

/-- A deterministic decision rule using only the number of plus outcomes. -/
noncomputable def BohacQramCount.countTest (n t : ℕ) (g : Fin (t + 1) → Bool) :
    Matrix (Fin t → Fin (2 ^ n)) (Fin t → Fin (2 ^ n)) ℂ :=
  ∑ k : Fin (t + 1), if g k then BohacQramCount.countProj n t k else 0

/-- Sufficiency of the plus count for every equal-prior exact-weight test. -/
def wishpool_target_prop : Prop :=
  ∀ n ≥ 1, ∀ t ≥ 1, ∀ m₀ m₁, m₀ ≤ 2 ^ n → m₁ ≤ 2 ^ n →
    ∀ e : Matrix (Fin t → Fin (2 ^ n)) (Fin t → Fin (2 ^ n)) ℂ,
      e.PosSemidef → (1 - e).PosSemidef →
        ∃ g : Fin (t + 1) → Bool,
          BohacQramCount.successProb n t m₀ m₁ e ≤ BohacQramCount.successProb n t m₀ m₁ (BohacQramCount.countTest n t g)
