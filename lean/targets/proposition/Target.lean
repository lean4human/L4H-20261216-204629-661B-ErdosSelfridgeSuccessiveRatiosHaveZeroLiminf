import Mathlib

noncomputable def erdosSelfridge (k : ℕ) : ℕ :=
  sInf {n : ℕ | k + 1 < n ∧
    ∀ p : ℕ, p.Prime → p ≤ k → ¬ (p ∣ n.choose k)}

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ k : ℕ, N ≤ k ∧ 2 ≤ k ∧
    (erdosSelfridge (k + 1) : ℝ) / (erdosSelfridge k : ℝ) < ε
