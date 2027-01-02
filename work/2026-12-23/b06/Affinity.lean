import Std
/- Scalar part of reflection-affinity.md. The law, its convergence, the
   Gaussian integral and Fourier averaging are hand arguments. -/
open Std Lean.Grind
namespace Affinity
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Tangents at 10 to 1/t and 1/t^2 with denominators cleared.
theorem tangents (t : R) (ht : 0 ≤ t) :
    (20-t)*t ≤ 100 ∧ (30-2*t)*t^2 ≤ 1000 := by
  have sq := OrderedRing.sq_nonneg (a := t-10)
  have := OrderedRing.mul_nonneg sq (show 0 ≤ 2*t+10 by grind)
  grind

-- B and Q have respective first two moments (4,20) and (2,6).
-- B Q is the reference weight. k is the mean of the independent lambda_i.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem mean (k : R) (hk : k = 2) :
    20*2+4*6+4*2*k = (10:R)*8 := by grind

-- h and j are the weighted averages of the reciprocal and reciprocal
-- square. c=C0, d=-C1, r=d/c. Averaged tangents give h and j bounds.
theorem correlation (c d h j r : R)
    (hc : 0 < c) (hr : d = r*c) (v : c = 4-h) (w : j ≤ d)
    (one : 20*8-80 ≤ 100*h) (two : 30*8-2*80 ≤ 1000*j) :
    1 ≤ 40*r := by
  by_cases bad : 40*r < 1
  · have := OrderedRing.mul_lt_mul_of_pos_right bad hc
    grind
  · grind

-- a = sqrt(1-r^2), p bounds the limiting retained mass from above
-- if one takes p = (1+a^3)/2. The same calculation applies to limsup.
theorem loss (a r p : R) (hr : 1 ≤ 40*r) (ha : 0 ≤ a)
    (root : a^2 + r^2 = 1) (project : 2*p ≤ 1+a^3) :
    1 ≤ 2400*(1-p) ∧ 1 < 3025*(1-p) := by
  have sq := OrderedRing.sq_nonneg (a := 40*r-1)
  have cap : 1600*a^2 ≤ 1599 := by grind
  have near := OrderedRing.sq_nonneg (a := 1-a)
  have top : 3200*a ≤ 3199 := by grind
  have mul := OrderedRing.mul_le_mul_of_nonneg_right cap ha
  grind

#print axioms tangents
#print axioms mean
#print axioms correlation
#print axioms loss
end Affinity
