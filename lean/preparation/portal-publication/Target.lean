import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, C > 1 ∧
    ∀ n : ℕ, n ≥ 2 → ∃ z : ℕ → ℂ,
      z 1 = 1 ∧
      (∀ i ∈ Finset.Icc 1 n, 1 ≤ ‖z i‖) ∧
      (∀ k ∈ Finset.Icc 2 (n + 1),
        ‖∑ i ∈ Finset.Icc 1 n, z i ^ k‖ < C ^ (-(n : ℝ)))
