import Mathlib

open Complex

namespace BzPnp

/-- Boolean variable mapped to complex phase -/
def boolToPhase (x : Bool) : ℂ :=
  if x then 1 else -1

/-- Clause coherence function for 3 literals -/
noncomputable def clauseCoherence (φ : ℕ → ℝ) (clause : List ℕ) : ℂ :=
  (1 / 3) * (clause.map (fun i => exp (I * φ i))).sum

/-- Local coherence potential: V_k = 1 - |C_k|² -/
noncomputable def clausePotential (φ : ℕ → ℝ) (clause : List ℕ) : ℝ :=
  1 - Complex.normSq (clauseCoherence φ clause)

end BzPnp
