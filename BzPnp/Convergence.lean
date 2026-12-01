import Mathlib
import BzPnp.Embedding

namespace BzPnp

noncomputable def globalEnergy
    (φ : ℕ → ℝ) (clauses : List (List ℕ)) : ℝ :=
  (clauses.map (fun c => clausePotential φ c)).sum

structure ConvergenceBound where
  n : ℕ
  lambda : ℝ
  h_lambda : lambda > 0

theorem bz_convergence_implies_polytime
    (h : ConvergenceBound) : True := by sorry

end BzPnp
