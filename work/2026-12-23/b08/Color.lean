import Std
open Std Lean.Grind Lean.Grind.OrderedRing

namespace Color
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- Vector part of a quaternion product.
def prod (s x y z t u v r : R) : R × R × R :=
  (s*u+t*x+y*r-z*v, s*v+t*y+z*u-x*r, s*r+t*z+x*v-y*u)
def n2 (a : R × R × R) := a.1^2 + a.2.1^2 + a.2.2^2
def dist2 (a b : R × R × R) := n2 (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def area (x y z u v r : R) := (y*r-z*v)^2 + (z*u-x*r)^2 + (x*v-y*u)^2

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem difference (s x y z t u v r : R) :
    dist2 (prod s x y z t u v r) (prod t u v r s x y z) = 4*area x y z u v r := by
  simp only [prod, dist2, n2]
  unfold area
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem discriminant (x y z u v r : R) :
    ((x^2+y^2+z^2)+(u^2+v^2+r^2))^2 - 4*area x y z u v r =
    ((x^2+y^2+z^2)-(u^2+v^2+r^2))^2 + 4*(x*u+y*v+z*r)^2 := by
  unfold area
  grind

-- In coordinates in which the unit test vector is (0,0,1).
theorem bound (x y z u v r : R) :
    area x y z u v r ≤
      (x^2+y^2+z^2+u^2+v^2+r^2) * (x^2+y^2+u^2+v^2) := by
  have ha := sq_nonneg (a := x^2+y^2)
  have hb := sq_nonneg (a := u^2+v^2)
  have h1 := sq_nonneg (a := x)
  have h2 := sq_nonneg (a := y)
  have h3 := sq_nonneg (a := u)
  have h4 := sq_nonneg (a := v)
  have hc := mul_nonneg (show 0 ≤ x^2+y^2 by grind) (show 0 ≤ u^2+v^2 by grind)
  have hd := sq_nonneg (a := x*u+y*v)
  have he := sq_nonneg (a := x*z+u*r)
  have hf := sq_nonneg (a := y*z+v*r)
  unfold area
  grind

#print axioms difference
#print axioms discriminant
#print axioms bound
end Color
