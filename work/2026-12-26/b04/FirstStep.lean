import Init
/- At the fixed point the reflected ratio is exactly 1 / p.
   t is an upper bound on the excess of that ratio over one. -/
open Std Lean.Grind
namespace FirstStep
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem fromFixed (x p t : R)
    (norm : p*p + 2*x*x = 1) (ht : 0 ≤ t)
    (ratio : 1 ≤ (1+t)*p) : x*x ≤ t := by
  have hx := OrderedRing.sq_nonneg (a := x)
  have hs := OrderedRing.sq_nonneg (a := 1-p)
  have hp : p ≤ 1 := by grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left hp ht
  grind

theorem firstMargin (x t : R) (h : x*x ≤ t) (lim : 19600*t ≤ 1) :
    140*x ≤ 1 := by
  apply Classical.byContradiction
  intro fail
  have h1 : 0 < 140*x-1 := by grind
  have h2 : 0 < 140*x+1 := by grind
  have h3 := OrderedRing.mul_pos h1 h2
  grind

#print axioms fromFixed
#print axioms firstMargin
end FirstStep
