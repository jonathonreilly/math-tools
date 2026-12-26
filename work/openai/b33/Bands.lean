import Std
/- Scalar steps for bounded sign tests. Probability and the plane-angle
   formula are outside this certificate. -/
namespace SignedBands
open Std Lean.Grind
variable {R : Type} [CommRing R]

theorem pairing (x y : R) :
    (1+x)*(1+y)+(1-x)*(1-y) = 2*(1+x*y) ∧
    (1+x)*(1-y)+(1-x)*(1+y) = 2*(1-x*y) := by grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem subtractScalar (b0 bt p n : R)
    (hp : p = 1 + bt) (hn : n = 1 - b0) :
    2*p + n ≤ 3 ↔ 2*bt ≤ b0 := by grind

/- x = sin(theta/2), z = r_tau, r = r_0.
   r^2 = 4*x^2*(1-x^2) is the squared double-angle identity. -/
theorem contraction (x z r : R)
    (hx : 2*x^2 ≤ 1) (hz : 0 ≤ z) (hzx : z ≤ x)
    (hr : r^2 = 4*x^2*(1-x^2)) :
    2*z^2 ≤ r^2 := by
  have hxx := OrderedRing.sq_nonneg (a := x)
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hzx hz
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hzx (show 0 ≤ x by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hx hxx
  grind

theorem converse (x z r : R)
    (hx : 0 ≤ x) (hz : 2*z ≤ r)
    (hr : r^2 = 4*x^2*(1-x^2)) :
    z ≤ x := by
  have hxx := OrderedRing.sq_nonneg (a := x^2)
  have hrx : r ≤ 2*x := by
    apply Classical.byContradiction
    intro h
    have hu : 0 < r := by grind
    have ha := OrderedRing.mul_lt_mul_of_pos_left (show 2*x < r by grind) hu
    have hb := OrderedRing.mul_le_mul_of_nonneg_right (show 2*x ≤ r by grind)
      (show 0 ≤ 2*x by grind)
    grind
  grind

#print axioms pairing
#print axioms subtractScalar
#print axioms contraction
#print axioms converse
end SignedBands
