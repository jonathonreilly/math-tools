import Std

namespace Shift
open Std Lean.Grind
variable {R : Type} [CommRing R]

def diff (x y z : R) := z - 4*y + 5*x

-- The six weights form a positive polynomial multiplier.
theorem certificate (a b c d e f g h : R) :
    3125 * diff a b c + 2500 * diff b c d + 1375 * diff c d e +
    600 * diff d e f + 205 * diff e f g + 44 * diff f g h =
    15625*a + 29*g + 44*h := by
  unfold diff
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- For example take L = 1/100 and a,...,h the eight pressure defects.
theorem three_choices (a b c d e f g h L : R)
    (h0 : diff a b c ≤ 2*L) (h1 : diff b c d ≤ 2*L)
    (h2 : diff c d e ≤ 2*L) (h3 : diff d e f ≤ 2*L)
    (h4 : diff e f g ≤ 2*L) (h5 : diff f g h ≤ 2*L) :
    a ≤ L ∨ g ≤ L ∨ h ≤ L := by
  have key := certificate a b c d e f g h
  grind

#print axioms certificate
#print axioms three_choices
end Shift
