import Std

/- The comparison is conditional on the two integral estimates.
   No analytic or lattice claims are axioms here. -/
open Std Lean.Grind

theorem joinRegions {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (e m b v : R) (energy : 0 ≤ e) (core : m ≤ 12288 * e)
    (tail : 15 * b ≤ 128 * e + m) (variance : v ≤ m + b) :
    v ≤ 13116 * e := by
  grind

theorem tailSquare {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] (x y : R) :
    x * x - 2 * (y * y) ≤ 2 * ((x-y) * (x-y)) := by
  have hp : 0 ≤ (x - 2*y)^2 := OrderedRing.sq_nonneg
  grind

#print axioms joinRegions
#print axioms tailSquare
