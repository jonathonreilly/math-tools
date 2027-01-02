import Init

open Std Lean.Grind

namespace Reading

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

-- The spectral inequality before integration.
theorem thirdMoment (x : R) (h : 0 ≤ x) :
    3*x - 2 ≤ x^3 := by
  have hs : 0 ≤ (1-x)^2 := OrderedRing.sq_nonneg
  have hp : 0 ≤ x+2 := by grind
  have hn := OrderedRing.mul_nonneg hs hp
  grind

-- u is the third moment of the mean projection against the odd state.
-- Among 12^3 ordered triples, 1320 have distinct indices, 408 repeat.
theorem words (t a b u : R)
    (hlo : t - 3*a ≤ u)
    (hhi : 2*1728*u ≤ 2*408*t + 1320*(t+b)) :
    55*t ≤ 55*b + 432*a := by grind

theorem seed (t a b : R) (h : 55*t ≤ 55*b + 432*a)
    (ha : 49152*a ≤ 1) (hb : 6144*b ≤ 1) :
    3072*t ≤ 1 := by grind

theorem rectangle (t d : R) (h : 3072*t ≤ 1)
    (hl : d*(1-2*t) ≤ 2*t) : 1535*d ≤ 1 := by
  by_cases hpos : 0 ≤ d
  · have hmul := OrderedRing.mul_le_mul_of_nonneg_right h hpos
    grind
  grind

theorem fourAxes (d0 d1 d2 d3 : R) (h0 : 1535*d0 ≤ 1)
    (h1 : 1535*d1 ≤ 1) (h2 : 1535*d2 ≤ 1) (h3 : 1535*d3 ≤ 1) :
    100*(8*d0+4*d1+2*d2+d3) < 1 := by grind

theorem twoReadings (v d t l a c r s : R)
    (h1 : v+d ≤ 2*l+r) (h2 : v+t ≤ l+s)
    (h3 : 2*l ≤ d+a) (h4 : 2*l ≤ t+c) :
    4*v+d ≤ 2*c+a+2*r+2*s := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem tangent (a b r t : R) (h : r^3 + 3*a^2*r = 2*(a^3+b^3)) :
    2*(a^3+b^3+t^3) - 3*r*(a^2+t^2) = (t-r)^2*(2*t+r) := by grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem slack (p : R) :
    2*p^3*(1+3*(2-p)^2) + 2*(2-p)^3*(1+3*p^2)
      - (1+3*p^2)*(1+3*(2-p)^2) = 3*(p-1)^4 := by grind

theorem blockSlack (x y z : R) :
    8*(x+z*y)^2+y^2 ≤ (8+32*z^2)*(x^2+y^2) := by
  have h1 : 0 ≤ (4*z*x-y)^2 := OrderedRing.sq_nonneg
  have h2 : 0 ≤ (z*y)^2 := OrderedRing.sq_nonneg
  have h3 : 0 ≤ y^2 := OrderedRing.sq_nonneg
  grind

theorem entropySign : 2^74 < (3 : Nat)^3 * 5^30 := by decide
theorem cubicConstant : (14868 : Nat) + 3*22^2 = 24*680 := by decide

-- For the two Walsh tests the odd mass is p*(1-p).
theorem thinSupport (p a b t : R) (ht : t = p*(1-p)) (ha : 12*a = 11*t)
    (hb : b = 0) (hp : 0 < p) (hp' : p < 1) : b < t ∧ 0 < a := by
  have h : 0 < 1-p := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h hp
  grind

-- Closed-threshold argument with the smoothing error already absorbed.
theorem closedThreshold (q L w : R) (hq : q ≤ 0) (hw : w < 1)
    (hL : 0 ≤ L) (he : L ≤ 2*((1-w)*q)) : q = 0 ∧ L = 0 := by
  have wpos : 0 < 1-w := by grind
  by_cases h : q < 0
  · have := OrderedRing.mul_lt_mul_of_pos_left h wpos
    grind
  have hz : q = 0 := by grind
  subst q
  grind

#print axioms thirdMoment
#print axioms words
#print axioms seed
#print axioms rectangle
#print axioms fourAxes
#print axioms twoReadings
#print axioms tangent
#print axioms slack
#print axioms entropySign
#print axioms cubicConstant
#print axioms blockSlack
#print axioms thinSupport
#print axioms closedThreshold

end Reading
