import Std
/- The calculation is algebraic in a right-handed quaternion frame.
   Positivity, disintegration and the operator comparison are hand arguments. -/
namespace TraceFrame
open Lean.Grind
section
variable {R : Type} [CommRing R]
-- The equations are those of A=(a,u,0,0) and B=(b,v,w,0).
theorem discriminant (a b c u v w : R)
    (ha : a*a + u*u = 1) (hb : b*b + v*v + w*w = 1) (hc : c = a*b - u*v) :
    1 - a*a - b*b - c*c + 2*a*b*c = (u*w)*(u*w) := by
  grind

-- Under these three input trace equations the reconstruction numerators
-- are exact even at a singular frame.
theorem solve (a b c u v w x y z t h j l : R)
    (h1 : h = a*x - u*y) (h2 : j = b*x - v*y - w*z)
    (h3 : l = c*x - (a*v+b*u)*y - a*w*z - u*w*t) :
    a*x - h = u*y ∧
    u*(b*x-j) - v*(a*x-h) = u*w*z ∧
    (c-2*a*b)*x + a*j + b*h - l = u*w*t := by
  grind

-- Opposite orientations of the last test differ by a triple product.
theorem order (a b c u v w x y z t : R) :
    (c*x - (a*v+b*u)*y - a*w*z + u*w*t) -
    (c*x - (a*v+b*u)*y - a*w*z - u*w*t) = 2*u*w*t := by
  grind
end

-- Upper bounds for errors in units of the trace mesh. Premises are
-- separately derived by subtraction with all denominators at least 1/10.
theorem errors (du dv ds dy dz dt : Nat)
    (hu : du ≤ 10) (hs : ds ≤ 60)
    (hv : dv ≤ 10*(3+du)) (hy : dy ≤ 10*(3+du))
    (hz : dz ≤ 10*(du + 3 + dv + 3 + ds))
    (ht : dt ≤ 10*(13 + ds)) :
    1 + dy + dz + dt ≤ 3000 := by omega

-- Exact comparisons after clearing the denominators in the card.
theorem budget :
    2 * 8^6 * 1000000 < (100:Nat)^6 ∧
    12000 * 125 = (1500000:Nat) ∧
    1000000 = (8:Nat) * 8 * 125^2 ∧
    (1000000 + 9*7000) * 6001 < (7000:Nat)*1000000 ∧
    4 * (8+4+2+1) * 100 = (6000:Nat) := by decide +kernel

#print axioms discriminant
#print axioms solve
#print axioms order
#print axioms errors
#print axioms budget
end TraceFrame
