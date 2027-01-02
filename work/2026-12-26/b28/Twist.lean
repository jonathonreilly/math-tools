import Init
open Std Lean Grind
open OrderedRing
namespace PinOrbit
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- q = exp(-I), t = K(z,cz)/K(z,z).  Cauchy-Schwarz and exp(-I) >= 1-I are inputs.
theorem reject_pin (q i t : R)
    (orbit : 2*q ≤ 1 + t^2) (tangent : 1-i ≤ q)
    (entry : 3000*i ≤ 1) (low : 0 ≤ t) (high : 1000*t ≤ 999) : False := by
  have h := mul_nonneg low (show 0 ≤ 999-1000*t by grind)
  grind
#print axioms reject_pin
end PinOrbit
