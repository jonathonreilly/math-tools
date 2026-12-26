import Std
open Std Lean.Grind
namespace FirstBit
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Twice the squared overlap of two normalized binary square-root rows.
-- The variables u and v are their signed biases.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem overlap (a b c d : R) (x : a^2+b^2=1) (y : c^2+d^2=1) :
    2*(a*c+b*d)^2 = 1+(a^2-b^2)*(c^2-d^2)+(2*a*b)*(2*c*d) := by
  have h : (a^2+b^2)*(c^2+d^2)=1 := by rw [x,y]; grind
  grind

-- Averaged projection and Jensen bounds. v is the average squared
-- bias and u the average bias. c is a covariance with a unit L2 test.
theorem covariance (b u v t c : R) (compress : 2*b ≤ 1+u^2+t^2)
    (jensen : t^2 ≤ 1-v) (cs : c^2 ≤ v-u^2) :
    c^2 ≤ 2*(1-b) := by grind

theorem veto (b c : R) (bound : c^2 ≤ 2*(1-b)) (large : 1 < 400*c^2) :
    1 < 100*(8*(1-b)) := by grind

-- Rectangular side doublings, log variables. h_i = -log B_i.
theorem boxes (a b c d e : R)
    (h1 : 1500*(2*a-b) ≤ 1) (h2 : 1500*(2*b-c) ≤ 1)
    (h3 : 1500*(2*c-d) ≤ 1) (h4 : 1500*(2*d-e) ≤ 1) :
    100*(16*a-e) ≤ 1 := by grind

#print axioms overlap
#print axioms covariance
#print axioms veto
#print axioms boxes
end FirstBit
