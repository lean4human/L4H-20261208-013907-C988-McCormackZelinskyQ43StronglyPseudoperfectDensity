import Mathlib

open Filter
open scoped BigOperators Topology

def q43StronglyPseudoperfect (n : ℕ) : Prop :=
  0 < n ∧
    (∃ T : Finset ℕ, T ⊆ n.properDivisors ∧ ∑ d ∈ T, d = n) ∧
    ∃ S : Finset ℕ, S ⊆ n.divisors ∧
      (∀ d ∈ n.divisors, d ∈ S ↔ n / d ∈ S) ∧ ∑ d ∈ S, d = 2 * n

noncomputable def q43Count (X : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 1 X).filter q43StronglyPseudoperfect).card

def wishpool_target_prop : Prop :=
  ∃ δ : ℝ, 0 < δ ∧ Tendsto (fun X : ℕ => (q43Count X : ℝ) / X) atTop (𝓝 δ)
