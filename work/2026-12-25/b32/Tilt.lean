/-
  Scalar checks for the change of measure. Operator comparisons, Fourier
  estimates, Haar conditional probabilities and integration are separate.
-/
open Std Lean.Grind
namespace Tilt
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Cost for truncating the derivative. v is a nonnegative derivative,
-- h the smoothing scale. The assumptions are x*v ≤ 2 and h*v ≤ 2.
theorem derivative (x h v : R) (hx : x*v ≤ 2) (hh : h*v ≤ 2) :
    (x+h)*v ≤ 4 := by grind

-- n and trQ are the count and heat trace divided by the same heat bound C.
theorem lowCount (n trQ : R) (lower : 63*n ≤ 64*trQ) (bound : trQ ≤ 51) :
    n ≤ 52 := by grind

-- If x,y are full masses and a,b their restrictions, and r ≥ 0
-- is a common retained fraction, then r x ≤ u y and l r y ≤ x.
theorem restrictMass (x y a b r l u : R)
    (hrx : r*x ≤ a) (hry : r*y ≤ b) (hax : a ≤ x) (hby : b ≤ y)
    (hl : 0 ≤ l) (hu : 0 ≤ u) (lower : l*b ≤ a) (upper : a ≤ u*b) :
    r*x ≤ u*y ∧ l*r*y ≤ x := by
  have h₁ := OrderedRing.mul_le_mul_of_nonneg_left hby hu
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_left hry hl
  grind

-- p controls the integral of the absolute difference of two densities.
-- f is the probability of a bad event for the comparison measure,
-- g its unnormalized tilted mass, z the normalizer.
theorem reweight (p f g z : R) (hz : 1-p ≤ z) (hg : g ≤ f+p)
    (small : 2*p ≤ 1) (nn : 0 ≤ f+p) : g ≤ 2*(f+p)*z := by
  have h : (1:R) ≤ 2*z := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_left h nn
  grind

#print axioms derivative
#print axioms lowCount
#print axioms restrictMass
#print axioms reweight
end Tilt
