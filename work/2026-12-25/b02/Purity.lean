import Std
open Std Lean.Grind

/- Scalar implications over a linearly ordered commutative ring.
   The analytic estimates and spectral identities supplying the premises
   are proved separately by hand. -/
namespace Purity
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- E = sum of elementary symmetric functions from degree two onward,
    L = purity loss, z = mean occupancy minus one half. -/
theorem sharp (E L z : R) (hE : L ≤ 2*E)
    (hz : 3*E ≤ 2*(2+E)*z) (h : 2*z ≤ 1) :
    3*L ≤ (8+2*L)*z := by
  have hm := OrderedRing.mul_nonneg (a := 2*E-L) (b := 3-2*z)
    (by grind) (by grind)
  grind

/-- w is the log defect. The hypothesis w*(1-L) ≤ L comes from
    integrating the increasing function 1/(1-x) on [0,L]. -/
theorem rectangle (L z w : R) (hL : 0 ≤ L) (hw : 0 ≤ w)
    (hsharp : 3*L ≤ (8+2*L)*z) (budget : 4004*z ≤ 1)
    (hlog : w*(1-L) ≤ L) :
    12010*L ≤ 8 ∧ 12002*w ≤ 8 := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left budget
    (c := 8+2*L) (by grind)
  have h' : 12010*L ≤ 8 := by grind
  have h'' := OrderedRing.mul_le_mul_of_nonneg_left h' hw
  grind

theorem box (a b c d : R) (ha : 12002*a ≤ 8) (hb : 12002*b ≤ 8)
    (hc : 12002*c ≤ 8) (hd : 12002*d ≤ 8) :
    100*(8*a+4*b+2*c+d) < 1 := by grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- A one-eigenvalue compression gives the smallest trial excess
    at fixed retained trace t. This is the cleared scalar formula. -/
theorem compressionIdentity (t : R) :
    1+t-2*t*t = (1-t)*(1+2*t) := by grind

theorem tailTest (t z : R) (ht : 0 ≤ t)
    (hz : (1-t)*(1+2*t) ≤ 2*(1+t)*z) (budget : 4004*z ≤ 1) :
    4004*(1-t)*(1+2*t) ≤ 2*(1+t) := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left budget
    (c := 2*(1+t)) (by grind)
  grind

/-- The exact lower bound at rank two can also be derived by pairing
    two probabilities x,y with x+y ≤ 1 and xy ≤ E. -/
theorem pairBound (x y E : R) (h : x+y ≤ 1) (hp : x*y ≤ E)
    (hs : E ≤ 1) :
    3*(1+x)*(1+y) ≤ (2+E)*(2+x+y) := by
  have hn := OrderedRing.mul_nonneg (a := 1-E) (b := 1-(x+y))
    (by grind) (by grind)
  grind

#print axioms sharp
#print axioms rectangle
#print axioms box
#print axioms compressionIdentity
#print axioms tailTest
#print axioms pairBound
end Purity
