import Init

/- Scalar reductions over a linearly ordered commutative ring.
   Integration is represented only by its indicated moment inequalities. -/
namespace Scan
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- m is the mean plaquette distance, e the mean action per plaquette.
-- halfMass inequalities follow by charging each move to its larger end.
theorem twoEnds (a s t m e : R) (ha : 0 ≤ a) (total : a = s+t)
    (halfMass : s ≤ m) (otherHalf : t ≤ m)
    (variance : 0 ≤ 2*e - m*m) : a*a ≤ 8*e := by
  have hm : a ≤ 2*m := by grind
  have hon : 0 ≤ 2*m := by grind
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_right hm ha
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left hm hon
  grind

-- Small rotations follow from a low cost at both ends.
-- The two action variables satisfy 2u = x² and 2v = y².
theorem moveThreshold (x y z r u v : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hr : 0 ≤ r)
    (tri : z ≤ x+y) (big : 2*r < z)
    (hu : x*x = 2*u) (hv : y*y = 2*v) :
    r*r ≤ 2*u ∨ r*r ≤ 2*v := by
  have ord : r ≤ x ∨ r ≤ y := by grind
  rcases ord with h | h
  · left
    have h₁ := OrderedRing.mul_le_mul_of_nonneg_right h hr
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left h hx
    grind
  · right
    have h₁ := OrderedRing.mul_le_mul_of_nonneg_right h hr
    have h₂ := OrderedRing.mul_le_mul_of_nonneg_left h hy
    grind

-- Real-variable versions of the pressure arithmetic.
theorem fourSides (z₀ z₁ z₂ z₃ z₄ : R)
    (h₁ : 1500*(2*z₀-z₁) ≤ 1) (h₂ : 1500*(2*z₁-z₂) ≤ 1)
    (h₃ : 1500*(2*z₂-z₃) ≤ 1) (h₄ : 1500*(2*z₃-z₄) ≤ 1) :
    100*(16*z₀-z₄) ≤ 1 := by
  grind

theorem twoWeights (s : R) (lo : 1 ≤ 2*s) (hi : s ≤ 1) :
    9*(1+s*s) ≤ 5*((1+s)*(1+s)) := by
  have p : 0 ≤ 2*s-1 := by grind
  have q : 0 ≤ 2-s := by grind
  have h := OrderedRing.mul_nonneg p q
  grind

#print axioms twoEnds
#print axioms moveThreshold
#print axioms fourSides
#print axioms twoWeights
end Scan
