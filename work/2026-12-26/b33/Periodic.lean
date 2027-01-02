import Std

/- Conversion to a periodic midpoint covariance. The two inequalities
   concerning spectral weights are hypotheses, derived in the note. -/
namespace Periodic
open Lean Grind
open OrderedRing
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem absorption {c tail obs S : R} (hc : 0 < c) (ht : 0 ≤ tail)
    (h : 2*c*S ≤ 2*c*tail+obs*(1+S))
    (hbudget : 6000*c*tail+3001*obs ≤ 2*c) :
    3000*S ≤ 1 := by
  have z := mul_nonneg (Std.le_of_lt hc) ht
  have pos : 0 < 2*c-obs := by grind
  apply Classical.byContradiction
  intro bad
  have v := mul_pos pos (show 0 < 3000*S-1 by grind)
  grind

theorem criterion {c r B C S M : R} (hc : 0 < c) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (hB : 1 ≤ B) (hvis : c*S ≤ c*r*(B-1)+(1-r)*M)
    (hcov : 2*M ≤ C*(1+S))
    (hbudget : 6000*c*(r*(B-1))+3001*((1-r)*C) ≤ 2*c) :
    3000*S ≤ 1 := by
  have h := mul_le_mul_of_nonneg_left hcov (show 0 ≤ 1-r by grind)
  have ht := mul_nonneg hr (show 0 ≤ B-1 by grind)
  exact absorption hc ht (by grind) hbudget

-- A concrete missed level with half-period weight 1/2.
theorem blind : (1:Nat) * 3000 > 4 ∧ (2+1)*(2+1) ≤ 2*(4+1) := by decide

#print axioms absorption
#print axioms criterion
#print axioms blind
end Periodic
