import Std
open Std Lean.Grind

namespace Filter
variable {S : Type} [CommRing S] [LE S] [LT S]
  [LawfulOrderLT S] [IsLinearOrder S] [OrderedRing S]

/-- The difference of the two Rayleigh quotients, denominators cleared.
    s,a,b,d are moments 0,1,2,3. The last expression before multiplying by s
    is the integral of (t-z)^2(t+z). -/
theorem tilt (s a b d z : S) (mean : s*z = a) (hs : 0 ≤ s)
    (pos : 0 ≤ d-z*b-z*z*a+z*z*z*s) : a*b ≤ s*d := by
  have e := OrderedRing.mul_nonneg hs pos
  have h : s*(d-z*b-z*z*a+z*z*z*s) = s*d-a*b := by
    rw [← mean]
    grind
  rw [h] at e
  grind

/-- Rayleigh quotient of the normalized residual at (Y-z)f.
    z is the mean. The unnormalized second term is the squared covariance. -/
theorem projected (s a b d z : S) (mean : s*z = a) :
    a*(d-2*z*b+z*z*a) - (b-z*a)^2 = a*d-b^2 ∧
    s*(b-2*z*a+z*z*s) = s*b-a^2 := by
  rw [← mean]
  grind

theorem square (x : S) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact OrderedRing.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have p := OrderedRing.mul_nonneg hn hn
    rw [Ring.neg_mul, Ring.mul_neg] at p
    grind

/-- Three strictly positive powers suffice to reject the unfiltered trial.
    The same test applies to consecutive shifted moments. -/
theorem reject (s a b d : S) (h : 5*b^2 ≤ 4*a*d) :
    a^2*(s*b-a^2) ≤ s^2*(a*d-b^2) := by
  have k := OrderedRing.mul_nonneg (square s)
    (show 0 ≤ 4*a*d - 5*b^2 by grind)
  have p := square (s*b-2*a^2)
  grind

omit [LE S] [LT S] [LawfulOrderLT S] [IsLinearOrder S] [OrderedRing S] in
theorem productRatio (u : S) :
    (1+u)*(1+u^3)-(1+u^2)^2 = u*(1-u)^2 := by grind

/-- For n at least 32, 3/2 times (n/(n-1))^8 times 2/n^3 is small. -/
theorem cost : 3000 * 3 * 32^8 < 31^8 * 32^3 := by decide +kernel

#print axioms tilt
#print axioms projected
#print axioms square
#print axioms reject
#print axioms productRatio
#print axioms cost
end Filter
