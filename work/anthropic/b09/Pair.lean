import Init
/- Scalar checks for the bilinear SU(2) commutator estimate. The law of
   the radii, Schur averaging and operator inequalities are hand proofs. -/
open Std Lean.Grind Lean.Grind.OrderedRing
namespace Commutator

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem radialBound (κ s c : R) (hκ : 0 ≤ κ) (hc : c ≤ s)
    (hd : 3 = 4*s + κ*c) : 3 ≤ (4+κ)*s := by
  have := mul_le_mul_of_nonneg_left hc hκ
  grind

theorem angularBound (a : R) (ha : 0 ≤ a) (hb : a ≤ 1) :
    8*a ≤ 4*(10*a-8*a^2) := by
  have := mul_nonneg ha (show 0 ≤ 1-a by grind)
  grind

theorem tripleBound (t : R) (ht : 0 ≤ t) (hu : t ≤ 1) :
    -(6-3*t) ≤ 2*(3-4*t) ∧ 2*(3-4*t) ≤ 6-3*t := by grind

-- If s is the radial sine moment, c is the moment of v⁻¹w.
theorem pairMoment (s c : R) (ha : 0 ≤ s) (hb : s ≤ 1)
    (h : 3*(1-c) = 3*(1-s)^2 + s^2) : 2*s ≤ 3*c := by
  have := mul_nonneg ha (show 0 ≤ 1-s by grind)
  grind

-- The mean minorization mass b is at least 6^(-3/2).
theorem minorMass (b : R) (hb : 0 ≤ b) (h : 1 ≤ 216*b^2) :
    1 ≤ 15*b := by
  apply Classical.byContradiction
  intro he
  have := mul_pos (show 0 < 1-15*b by grind) (show 0 < 1+15*b by grind)
  have := sq_nonneg (a := b)
  grind

-- a and c stand for K times the two sine moments. loss is K²(1-‖T‖⁴).
theorem fourthPowerLoss (a c b loss : R) (ha : 3 ≤ 2*a)
    (hc : 2 ≤ c) (hb : 1 ≤ 15*b) (h : 4*b*a*c ≤ 15*loss) :
    4 ≤ 75*loss := by
  have hc' : 0 ≤ c := by grind
  have h₁ := mul_le_mul_of_nonneg_right hb (show 0 ≤ a by grind)
  have h₂ : 1 ≤ 10*b*a := by grind
  have := mul_le_mul_of_nonneg_right h₂ hc'
  grind

theorem takeRoot (x k : R) (h : 4 ≤ 75*k^2*(1-x^4)) :
    1 ≤ 75*k^2*(1-x) := by
  have h₀ := sq_nonneg (a := x+1)
  have h₁ := mul_nonneg (sq_nonneg (a := 1-x))
    (show 0 ≤ (x+1)^2+2 by grind)
  have := mul_nonneg (sq_nonneg (a := k)) h₁
  grind

#print axioms radialBound
#print axioms angularBound
#print axioms tripleBound
#print axioms pairMoment
#print axioms minorMass
#print axioms fourthPowerLoss
#print axioms takeRoot
end Commutator
