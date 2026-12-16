import Mathlib

open scoped Topology

def E415Realizes (n k : ℕ) (p : Equiv.Perm (Fin k)) : Prop :=
  ∃ u : ℕ, u + k < n ∧
    ∀ i j : Fin k, Nat.totient (u + i.val + 1) < Nat.totient (u + j.val + 1) ↔ p i < p j

def E415AllPatterns (n k : ℕ) : Prop :=
  ∀ p : Equiv.Perm (Fin k), E415Realizes n k p

noncomputable def E415Threshold (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range n).filter (E415AllPatterns n)).sup id

noncomputable def E415TripleLog (n : ℕ) : ℝ :=
  Real.log (Real.log (Real.log (n : ℝ)))

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    Filter.Tendsto (fun n : ℕ => (E415Threshold n : ℝ) / E415TripleLog n)
      Filter.atTop (𝓝 c)
