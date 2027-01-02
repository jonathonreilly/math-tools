import Std

namespace Affinity
open Lean.Grind

-- Input g is the nonnegative amplitude. The right side is nonnegative.
theorem residue {R : Type} [CommRing R] (g u : R) :
    (g-u)^2 + (g*u-1)^2 - (g-1)^2 =
      (g-1)^2*u^2 + 2*g*(u-1)^2 := by
  grind

-- Orthogonal projection with constant coefficient 1-h.
theorem centered {R : Type} [CommRing R] (h t v b : R) :
    5*t + 16*b^2 - 2*h =
      2*(4*t + 4*b*v + v^2 - 4*h) + (4*b-v)^2 +
      3*h^2 + 3*(2*h-h^2-t-v^2) := by
  grind

-- Coarse observations. A rational bound for the scalar local comparison.
theorem coarse {R : Type} [CommRing R] (a b : R) :
    17*(41*((1-b)^2+2*(b^2-a^2)) - 24*((1-b)^2+2*(b-a))) =
      (17*(1-b)-24*(b-a))^2+2*(b-a)^2+1972*a*(b-a) := by
  grind

-- All four rectangular trace losses, with the log bound provided as input.
theorem budget (d0 d1 d2 d3 M : Int)
    (h0 : 1500*d0 ≤ M) (h1 : 1500*d1 ≤ M)
    (h2 : 1500*d2 ≤ M) (h3 : 1500*d3 ≤ M) :
    100*(8*d0+4*d1+2*d2+d3) ≤ M := by omega

#print axioms residue
#print axioms centered
#print axioms coarse
#print axioms budget
end Affinity
