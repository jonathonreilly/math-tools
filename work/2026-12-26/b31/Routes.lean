import Init

open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- The variance of a pooled weight uses the variability of acceptance.
theorem pooledVariance (w a m e : R) (h : w ≤ a + e) :
    w - m^2 ≤ (a - m^2) + e := by grind

-- Completing the square for one pair of swapped densities p,q.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem orbitSquare (p q z : R) :
    (p+q) * (q*(z-p)^2 + p*(z-q)^2) =
      ((p+q)*z - 2*p*q)^2 + p*q*(p-q)^2 := by grind

-- Cauchy for the load bound, with d = exp(kappa) - 1.
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem loadSquare (s t l u d : R) :
    (d*s^2+4*l^2)*(t^2+d*u^2) - d*(s*t+2*l*u)^2 =
      (2*l*t-d*s*u)^2 := by grind

theorem loadBound (s t l u d x : R) (hd : 0 ≤ d) (hx : 0 ≤ x)
    (h : x ≤ s*t+2*l*u) :
    d*x^2 ≤ (d*s^2+4*l^2)*(t^2+d*u^2) := by
  have h1 : 0 ≤ (s*t+2*l*u)-x := OrderedAdd.sub_nonneg_iff.mpr h
  have h2 : 0 ≤ (s*t+2*l*u)+x := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h1 h2
  have h4 : x^2 ≤ (s*t+2*l*u)^2 := by grind
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left h4 hd
  have h6 := loadSquare s t l u d
  have h7 : 0 ≤ (2*l*t-d*s*u)^2 := OrderedRing.sq_nonneg
  grind

-- Product model single-site trace identity, with rho = 2t/(1+t^2).
omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem signPurity (t : R) :
    (1+t^2)^2 - 2*t^2 = 1+t^4 := by grind

theorem rectangleBudget : (8+4+2+1 : Nat)*100 = 1500 := by decide +kernel

#print axioms pooledVariance
#print axioms orbitSquare
#print axioms loadSquare
#print axioms loadBound
#print axioms signPurity
#print axioms rectangleBudget
