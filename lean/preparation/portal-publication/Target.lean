import Mathlib

def erdos18Represents (n k t : ℕ) : Prop :=
  ∃ D : Finset ℕ, D ⊆ n.divisors ∧ D.card ≤ k ∧ D.sum id = t

def erdos18Covers (n k : ℕ) : Prop :=
  ∀ t : ℕ, 0 < t → t < n → erdos18Represents n k t

noncomputable def erdos18H (n : ℕ) : ℕ :=
  sInf {k : ℕ | erdos18Covers n k}

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, 2 ≤ N ∧ ∀ n : ℕ, N ≤ n →
      (erdos18H n.factorial : ℝ) < (n : ℝ) ^ ε
