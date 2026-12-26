import Init
open Std Lean.Grind

namespace Trial
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
         [IsLinearOrder R] [OrderedRing R]

-- r = total excess over the trial eigenvalue, v = visible excess,
-- b = q² exp(s). The two inequalities are the squared trace estimate
-- and squared test at the target h.
theorem trialBound (r v h b : R)
    (v0 : 0 ≤ v) (vh : v ≤ h)
    (miss : (r-v)^2 ≤ b*(1+r)) (test : b*(1+h) ≤ (h-v)^2) :
    r ≤ h := by
  apply Classical.byContradiction
  intro bad
  have hr : 0 < r-h := by grind
  have hh : 0 ≤ h := by grind
  have hv : 0 ≤ h-v := by grind
  have rv : 0 ≤ r-v := by grind
  have p := OrderedRing.mul_nonneg hh rv
  have p' := OrderedRing.mul_nonneg v0 hv
  have pos : 0 < (r-v)+(h-v)+h*(r-v)+v*(h-v) := by grind
  have gap := OrderedRing.mul_lt_mul_of_pos_left pos hr
  have t₁ := OrderedRing.mul_le_mul_of_nonneg_left miss (show 0 ≤ 1+h by grind)
  have t₂ := OrderedRing.mul_le_mul_of_nonneg_left test (show 0 ≤ 1+r by grind)
  grind
#print axioms trialBound

end Trial
