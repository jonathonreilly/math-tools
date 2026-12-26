import Std

-- Scalar identities for a bounded likelihood contrast. The probability
-- laws, the kernel comparison and the logarithm bound are hand arguments.
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Contrast

section
variable {R : Type} [CommRing R]

-- l is the joint to product likelihood, z is its contrast.
theorem score (l z : R) (hz : (l+1)*z = l-1) :
    (1-z)*(l+1) = 2 ∧
    2*l*z = (l-1)*z + (l-1) ∧ 2*z = (l-1) - (l-1)*z := by
  grind

-- s is the nonnegative square root of l. The two right sides are
-- nonnegative, so clearing the denominator gives both comparisons.
theorem squares (s z : R) (hz : (s^2+1)*z = s^2-1) :
    (s^2+1)*((s^2-1)*z - (s-1)^2) = 2*s*(s-1)^2 ∧
    (s^2+1)*(2*(s-1)^2 - (s^2-1)*z) = (s-1)^4 := by
  grind

end

variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- J is the mean contrast. h is the one-axis log defect.
theorem target (J h : R) (hj : 6001*J ≤ 1)
    (hh : 0 ≤ h) (hp : h*(1-J) ≤ 4*J) :
    1500*h ≤ 1 := by
  have ht := mul_le_mul_of_nonneg_left hj hh
  grind

-- If the sum of the two scaled costs is at most K/6001.
theorem split (K J a b : R) (hk : 0 < K)
    (hm : K*J ≤ a+b) (ha : 12002*a ≤ K) (hb : 12002*b ≤ K) :
    6001*J ≤ 1 := by
  by_cases e : 6001*J ≤ 1
  · exact e
  have v := mul_lt_mul_of_pos_left (show 1 < 6001*J by grind) hk
  grind

-- A sign statistic has absolute mean difference c. The hypotheses
-- come from Cauchy-Schwarz and the comparison with affinity.
theorem sign_test (c J h : R) (hc : 1 < 4*c)
    (hj : c*c ≤ 4*J) (hh : 2*J ≤ 3*h) :
    1 < 100*h := by
  have hn := mul_nonneg (show 0 ≤ 4*c-1 by grind) (show 0 ≤ 4*c-1 by grind)
  grind

#print axioms score
#print axioms squares
#print axioms target
#print axioms split
#print axioms sign_test
end Contrast
