import Std
/- Cheap one-axis screens.  p is the largest normalized short-time
   spectral weight, b the excited-to-top ratio. -/
open Lean.Grind
section
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

theorem highPurity {P p b : R} (hm : P ≤ p) (h : 29 ≤ 49*P)
    (hc : P ≤ p^2+(1-p)^2) (hb : p*(1+b) = 1) :
    5 ≤ 7*p ∧ 5*b ≤ 2 := by
  have hs : 0 < 7*p-2 := by grind
  have hlo : 5 ≤ 7*p := by
    apply Classical.byContradiction
    intro hn
    have hprod := OrderedRing.mul_pos hs (show 0 < 5-7*p by grind)
    grind
  have hp : 0 < p := by grind
  refine ⟨hlo, ?_⟩
  apply Classical.byContradiction
  intro hn
  have hprod := OrderedRing.mul_pos hp (show 0 < 5*b-2 by grind)
  grind

theorem twoSliceScreen (B P : R) (h : 2*B ≤ P) (hl : 1 ≤ 4*B) :
    1 ≤ 2*P := by grind
end
theorem directBudget : 4096 * 2^10 < 5^10 := by decide +kernel
#print axioms highPurity
#print axioms twoSliceScreen
#print axioms directBudget
