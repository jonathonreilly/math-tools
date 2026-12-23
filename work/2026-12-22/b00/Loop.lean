-- Algebra for two conditional SU(2) holonomies. No probability or operator
-- theory is imported. All inequalities below are cleared of denominators.
import Init
open Lean.Grind
namespace Loop
variable {R : Type} [CommRing R]

-- Dot product of the coordinate vectors for xy and yx, i.e. Re(xy(yx)*).
theorem scalar_part (a b x y z r s t : R) :
    (a*b - x*r - y*s - z*t)^2 +
    (a*r+b*x+(y*t-z*s))*(a*r+b*x-(y*t-z*s)) +
    (a*s+b*y+(z*r-x*t))*(a*s+b*y-(z*r-x*t)) +
    (a*t+b*z+(x*s-y*r))*(a*t+b*z-(x*s-y*r)) =
    (a^2+x^2+y^2+z^2)*(b^2+r^2+s^2+t^2) -
    2*((y*t-z*s)^2+(z*r-x*t)^2+(x*s-y*r)^2) := by grind

-- A Haar factor anywhere kills the deterministic part.
theorem product_weights (a b : R) :
    (1-a)*(1-b) + a*(1-b) + (1-a)*b = 1-a*b := by grind

variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

theorem one_link (k K m c : R) (hk : 0 ≤ k) (hK : k ≤ K) (hm : 0 ≤ m)
    (hc : 0 ≤ c) (hcm : c ≤ m) (h : 4*m+k*c = 1) :
    0 ≤ 1-4*m ∧ (4+K)*(1-4*m) ≤ K := by
  have h1 := OrderedRing.mul_nonneg hk hc
  have h2 := OrderedRing.mul_nonneg hk (show 0 ≤ m-c by grind)
  have h3 := OrderedRing.mul_nonneg (show 0 ≤ K-k by grind) hm
  grind

-- Four times the mean for two isotropic-or-point second moments.
def mix4 (a b u v z : R) : R :=
  3*(1-a)*(1-b) + 4*a*(1-b)*u + 4*(1-a)*b*v + 4*a*b*z

theorem mean_bounds (a b u v z : R)
    (ha : 0 ≤ a) (ha' : a ≤ 1) (hb : 0 ≤ b) (hb' : b ≤ 1)
    (hu : 0 ≤ u) (hu' : u ≤ 1) (hv : 0 ≤ v) (hv' : v ≤ 1)
    (hz : 0 ≤ z) (hz' : z ≤ 2) :
    3*(1-a)*(1-b) ≤ mix4 a b u v z ∧
    3-3*(a+b) ≤ mix4 a b u v z ∧ mix4 a b u v z ≤ 3+3*(a+b) := by
  have hab := OrderedRing.mul_nonneg ha hb
  have h1 := OrderedRing.mul_nonneg ha (show 0 ≤ 1-b by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 ≤ 1-a by grind) hb
  have p := OrderedRing.mul_nonneg h1 hu
  have q := OrderedRing.mul_nonneg h2 hv
  have w := OrderedRing.mul_nonneg hab hz
  have p' := OrderedRing.mul_nonneg h1 (show 0 ≤ 1-u by grind)
  have q' := OrderedRing.mul_nonneg h2 (show 0 ≤ 1-v by grind)
  have w' := OrderedRing.mul_nonneg hab (show 0 ≤ 2-z by grind)
  unfold mix4
  grind

#print axioms scalar_part
#print axioms product_weights
#print axioms one_link
#print axioms mean_bounds
end Loop
