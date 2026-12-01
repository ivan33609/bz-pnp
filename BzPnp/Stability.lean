import Mathlib
import BzPnp.Embedding

open Complex

namespace BzPnp

noncomputable def coherenceField (φ : ℕ → ℝ) : ℂ :=
  clauseCoherence φ []

theorem field_stability : True := by sorry

end BzPnp
