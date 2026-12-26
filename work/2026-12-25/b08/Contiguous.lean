import Init
open Lean.Grind
-- x = 5n in the Pochhammer ratios. Coefficients cleared by 12 and 336.
theorem twoShift {R : Type} [CommRing R] (x : R) :
    -3 * (x-4) * (x+1) + (x-3) * (x-4) +
    2 * (x-3) * (x+2) = 12 := by grind

theorem threeShift {R : Type} [CommRing R] (x : R) :
    -7 * (x-8) * (x-3) * (x+2)
    -9 * (x-6) * (x-8) * (x-3)
    +14 * (x-6) * (x-1) * (x-8)
    +2 * (x-6) * (x-1) * (x+4) = 336 := by grind
#print axioms twoShift
#print axioms threeShift
