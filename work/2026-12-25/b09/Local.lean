import Std
open Std Lean.Grind
namespace LocalCheck
variable {R : Type} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- a = A(s), e = exp a, b ≥ 0 is A'(s), v is a nonnegative speed.
-- Clear denominators after bounding the absolute component series.
theorem localSpeed (a e b v : R) (hv : 0 ≤ v) (hb : 0 ≤ b)
    (expBound : e*(1-a) ≤ 1) (raw : v*(2-e) ≤ 2*b*e) (small : 2*a ≤ 1) :
    v*(1-2*a) ≤ 2*b := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left expBound hv
  have j := OrderedRing.mul_le_mul_of_nonneg_left expBound hb
  have k := OrderedRing.mul_le_mul_of_nonneg_right raw (show 0 ≤ 1-a by grind)
  grind

-- x=72s, g=V x^4. This bound uses the hand-integrated cost inequality.
theorem interval (x g a cost : R) (ha : 0 ≤ a) (hc : 0 ≤ cost)
    (hx : 7*x ≤ 1) (hg : 2401*g ≤ 1) (defn : (1-x)*a = g)
    (budget : cost*(1-2*a) ≤ 2*a) : 2058*a ≤ 1 ∧ 1028*cost ≤ 1 := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right hx ha
  have bound : 2058*a ≤ 1 := by grind
  have t := OrderedRing.mul_le_mul_of_nonneg_right bound hc
  grind

-- For X=(1+sqrt(3)n)/2, Y=(1+sqrt(3)m)/2, the vector XY-YX
-- is (3/2)n × m. Here r is the squared chord distance.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem angle (x y z u v w r : R)
    (n : x^2+y^2+z^2 = 1) (m : u^2+v^2+w^2 = 1)
    (dist : 2*r = 3*(1-(x*u+y*v+z*w))) :
    9*((y*w-z*v)^2+(z*u-x*w)^2+(x*v-y*u)^2) = 4*r*(3-r) := by
  have h : (y*w-z*v)^2+(z*u-x*w)^2+(x*v-y*u)^2 + (x*u+y*v+z*w)^2 =
      (x^2+y^2+z^2)*(u^2+v^2+w^2) := by grind
  rw [n, m] at h
  have h2 := congrArg (fun q : R => q^2) dist
  grind

#print axioms localSpeed
#print axioms interval
#print axioms angle
end LocalCheck
