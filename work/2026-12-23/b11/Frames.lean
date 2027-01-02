import Std

open Lean.Grind Std
namespace Frames
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- The conditional score variance term after multiplying by the mass.
theorem curvature (f fp fpp second a : R)
    (hf : 0 ≤ f) (hv : fp^2 ≤ f*second) (hd : second - a*f ≤ fpp) :
    -(a*f^2) ≤ fpp*f - fp^2 := by
  have h := OrderedRing.mul_nonneg hf (show 0 ≤ fpp-second+a*f by grind)
  grind

-- Centered products averaged with normalized Haar.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem convolution (x y : R) : (1+x)*(1+y) - 1 - x - y = x*y := by grind

-- Two imaginary quaternion units act by half-turns.
theorem axes (x y z : R) :
    4*(x^2+y^2+z^2) ≤
      (2*y)^2+(2*z)^2 + (2*x)^2+(2*z)^2 := by
  have : 0 ≤ z^2 := OrderedRing.sq_nonneg
  grind

-- t = block length parameter times block energy. Inputs are the two
-- loop Cauchy bounds and a path from the common base to one vertex.
theorem vertex (t di dj base v : R)
    (hi : di ≤ 6*t) (hj : dj ≤ 6*t) (ha : 4*base ≤ di+dj)
    (hp : v ≤ 2*base+12*t) : v ≤ 18*t := by grind

theorem block (l energy mass : R) (h : mass ≤ (15*l)*(18*(l*energy))) :
    mass ≤ 270*l^2*energy := by grind

-- A different spatial pinning is permitted in each rectangular pair.
theorem rect (e a b : R) (ha : -2*e ≤ a) (hb : b ≤ 4*e) :
    b - 2*a ≤ 8*e := by grind

theorem four (e a b c d : R) (ha : a ≤ 8*e) (hb : b ≤ 16*e)
    (hc : c ≤ 32*e) (hd : d ≤ 64*e) : 8*a+4*b+2*c+d ≤ 256*e := by grind

theorem threshold :
    256*4096 = (2:Nat)^20 ∧ (100:Nat)*(30+1) < 4096 := by decide

-- At M <= 2 the signed convolution estimate is bounded by
-- 2^(1/3) * (2^(-15))^(5/6). Compare sixth powers with 2^(-72).
theorem signedTest : (2:Nat)^2 * (2^12)^6 < (2^15)^5 := by decide

-- Necessary obstruction from three open partition functions.
theorem obstruction (a b c : R) (h : 8*(a*c-b^2) ≤ a*c) :
    7*a*c ≤ 8*b^2 := by grind

-- Fourth Schatten moment compared to the mixed spectral bound.
theorem mixed (x q : R) (h : x^2 ≤ q^2) : x^4 ≤ x^2*q^2 := by
  have h0 := OrderedRing.mul_nonneg
    (show 0 ≤ x^2 from OrderedRing.sq_nonneg) (show 0 ≤ q^2-x^2 by grind)
  grind

#print axioms curvature
#print axioms convolution
#print axioms axes
#print axioms vertex
#print axioms block
#print axioms rect
#print axioms four
#print axioms threshold
#print axioms signedTest
#print axioms obstruction
#print axioms mixed
end Frames
