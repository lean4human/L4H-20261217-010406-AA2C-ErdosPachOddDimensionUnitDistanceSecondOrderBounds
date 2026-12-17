import Mathlib

noncomputable def unitDistancePairs {d : ℕ} (points : Finset (EuclideanSpace ℝ (Fin d))) : ℕ := by
  classical
  exact ((points.powersetCard 2).filter fun pair =>
    ∃ x ∈ pair, ∃ y ∈ pair, dist x y = 1).card

noncomputable def maxUnitDistances (d n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ points : Finset (EuclideanSpace ℝ (Fin d)),
    points.card = n ∧ unitDistancePairs points = k}

def leadingCoefficient (d : ℕ) : ℝ :=
  (((d / 2 : ℕ) : ℝ) - 1) / (2 * ((d / 2 : ℕ) : ℝ))

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 5 ≤ d → Odd d → ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      leadingCoefficient d * (n : ℝ) ^ 2 + c₁ * (n : ℝ) ^ (4 / 3 : ℝ) ≤ (maxUnitDistances d n : ℝ) ∧
      (maxUnitDistances d n : ℝ) ≤ leadingCoefficient d * (n : ℝ) ^ 2 + c₂ * (n : ℝ) ^ (4 / 3 : ℝ)
