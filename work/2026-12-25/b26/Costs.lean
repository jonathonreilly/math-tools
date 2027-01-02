import Std
set_option autoImplicit false
namespace Costs

-- Pointwise supremum representation of the perspective. Multiply
-- u^2/v - (2uz - vz^2) by v to avoid division.
theorem perspective {R : Type} [Lean.Grind.CommRing R] (u v z : R) :
    u^2 - v*(2*u*z - v*z^2) = (u - v*z)^2 := by grind

-- A rational certificate for the discrepancy at any test in [-1,1].
theorem padding (du dv e z : Rat) (h₁ : -e ≤ du) (h₂ : du ≤ e)
    (h₃ : -2*e ≤ dv) (h₄ : dv ≤ 2*e)
    (hz : -1 ≤ z) (hz' : z ≤ 1) :
    2*du*z - dv*z^2 ≤ 4*e := by
  have upper : du*z ≤ e := by
    by_cases h : 0 ≤ z
    · have := Rat.mul_le_mul_of_nonneg_right h₂ h
      have := Rat.mul_le_mul_of_nonneg_left hz' (show 0 ≤ e by grind)
      grind
    · have := Rat.mul_le_mul_of_nonneg_right h₁ (show 0 ≤ -z by grind)
      have := Rat.mul_le_mul_of_nonneg_left hz (show 0 ≤ e by grind)
      grind
  have t := Rat.mul_le_mul_of_nonneg_right (show 0 ≤ 1-z by grind)
    (show 0 ≤ 1+z by grind)
  have z2 : 0 ≤ z^2 := by
    by_cases h : 0 ≤ z
    · have := Rat.mul_le_mul_of_nonneg_right h h
      grind
    · have h' : 0 ≤ -z := by grind
      have := Rat.mul_le_mul_of_nonneg_right h' h'
      grind
  have := Rat.mul_le_mul_of_nonneg_right h₃ z2
  have := Rat.mul_le_mul_of_nonneg_left (show z^2 ≤ 1 by grind)
    (show 0 ≤ 2*e by grind)
  grind

-- Cleared local affinity identity. Here h is the geometric mean
-- and l = m - h. The two sides of (m+h)*l=r^2 are independent
-- of the harmonic truncation argument.
theorem triangular {R : Type} [Lean.Grind.CommRing R]
    (m h r : R) (hyp : h^2 = m^2-r^2) :
    (m-h)*(m+h)=r^2 := by grind

theorem prefixBudget (grid error test loss : Rat)
    (hg : 100000*grid ≤ 1) (he : 100000*error ≤ 1)
    (ht : 3200*test ≤ 1) (hl : loss ≤ 2*(grid+error+test)) :
    1501*loss ≤ 1 := by grind

theorem rejectEven (w test error loss : Rat)
    (h : 0 ≤ w) (hl : test-error ≤ 2*loss)
    (ht : 50*w*(test-error) > 1) : 100*w*loss > 1 := by
  have := Rat.mul_le_mul_of_nonneg_left hl h
  grind

-- Geometric spin sum with x ≤ 1/2.
theorem lineCost (x : Rat) (h : 0 ≤ x) (h' : 2*x ≤ 1) :
    1+x-(1-x)^3 ≤ 32*x*(1-x)^3 := by
  have y : 0 ≤ 1-2*x := by grind
  have s := Rat.mul_le_mul_of_nonneg_right y y
  have c := Rat.mul_le_mul_of_nonneg_right s y
  have d : 1 ≤ 8*(1-x)^3 := by grind
  have := Rat.mul_le_mul_of_nonneg_left d h
  have e := Rat.mul_le_mul_of_nonneg_right h h
  have := Rat.mul_le_mul_of_nonneg_right h' (show 0 ≤ x*x by grind)
  grind

-- Bound after paying for each hemisphere under both squared densities.
theorem bandCost (q b : Rat) (hb : 0 ≤ b) (hq : 4*b ≤ q) :
    (1+b)*(1-q/2) ≤ 1-q/4 := by
  have := Rat.mul_le_mul_of_nonneg_left (show 0 ≤ q by grind) hb
  grind

-- Score covariance for the common three-variable panel.
theorem triple {R : Type} [Lean.Grind.CommRing R]
    (p a b c d l r : R) :
    let v := p*(1-p)
    let cij := (1-p)*(a*b+l)+p*(c*d+r)-((1-p)*a+p*c)*((1-p)*b+p*d)
    v*cij - (v*(c-a))*(v*(d-b)) = v*((1-p)*l+p*r) := by
  dsimp
  grind

#print axioms perspective
#print axioms padding
#print axioms triangular
#print axioms prefixBudget
#print axioms rejectEven
#print axioms lineCost
#print axioms bandCost
#print axioms triple
end Costs
