import Init
open Lean.Grind Std
namespace Staple
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- v2 = |v|^2, vr = v dot r, r2 = |r|^2, b2 = |b|^2.
-- The second hypothesis is the nonnegativity of |v+2r|^2.
theorem tube (v2 vr r2 b2 : R)
    (small : 2*(r2+b2) < v2) (sq : 0 ≤ v2+4*vr+4*r2) :
    0 < v2+2*vr+r2-b2 := by
  grind

-- Integrals of the even powers 2,4,6,8 of one Haar S^3 coordinate.
-- Polynomial coefficients are 8! times the Taylor majorant at 4u.
theorem sign (f m2 m4 m6 m8 : R)
    (h2 : 4*m2 = 1) (h4 : 6*m4 = 3*m2)
    (h6 : 8*m6 = 5*m4) (h8 : 10*m8 = 7*m6)
    (majorant : 40320*f ≤ 40320 - 20160*4^2*m2 + 1680*4^4*m4 -
                 56*4^6*m6 + 4^8*m8) :
    45*f ≤ -1 := by
  grind

-- Cube the diagonal eigenvalue ((sqrt 3 + i)/2)*a of one oriented link.
-- Outputs are scaled by 8. Flipping the angle negates the imaginary part.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem thirdTurn (r a : R) (hr : r^2 = 3) :
    (r*a)^3 - 3*(r*a)*a^2 = 0 ∧
    3*(r*a)^2*a - a^3 = 8*a^3 := by
  grind

-- Pairing opposite transverse components cancels them in both parts.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem opposed (s c u v : R) :
    (-(s*u) - c*v) + (-(s*u) + c*v) +
    (-(s*u) - c*v) + (-(s*u) + c*v) +
    (-(s*u) - c*v) + (-(s*u) + c*v) = -(6*s*u) := by
  grind

#print axioms tube
#print axioms sign
#print axioms thirdTurn
#print axioms opposed
end Staple
