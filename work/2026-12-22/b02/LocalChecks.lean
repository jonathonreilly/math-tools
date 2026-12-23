import Std
open Std Lean.Grind
namespace LocalChecks
variable {R : Type} [CommRing R]

/- With x+y=1 the moment threshold is attained when 3P=2. -/
theorem pair (x : R) :
    8 * (x^3 + (1-x)^3) - 9 * (x^2 + (1-x)^2)^2 =
      -((3*(x^2 + (1-x)^2) - 2)^2) := by grind

/- Transfer ratio of the two-state example. The identity is homogeneous in
   the two masses x and y, before any logarithms or limits. -/
theorem twoMasses (x y : R) :
    (x + y) * (x^3 + y^3) - (x^2 + y^2)^2 = x*y*(x-y)^2 := by grind

theorem axes (a b c d e : R) :
    8*(2*a-b) + 4*(2*b-c) + 2*(2*c-d) + (2*d-e) = 16*a-e := by grind

/- U^2 times (g + U*n*dg) times (f + U*n*df - p).
   Remove the quadratic and quartic terms to expose the cubic transport term. -/
theorem cubic (u n g dg f df p : R) :
    u^2*(g+u*n*dg)*(f+u*n*df-p) =
    u^2*g*(f-p) + u^3*n*((dg*f+g*df)-p*dg) + u^4*n^2*dg*df := by grind

/- Scalar crossing arithmetic on the entropy band. -/
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem lastSegment (lower start finish drift loss : R)
    (enter : lower + loss < start) (rise : start + drift ≤ finish + loss)
    (nonneg : 0 ≤ drift) : lower < finish := by grind

theorem duration (start finish drift loss : R)
    (enter : 1 < start) (rise : start + drift ≤ finish + loss)
    (long : 1500 + loss ≤ drift) : 1501 < finish := by grind

#print axioms pair
#print axioms twoMasses
#print axioms axes
#print axioms cubic
#print axioms lastSegment
#print axioms duration
end LocalChecks
