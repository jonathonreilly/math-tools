import Std

/- Robust binary obstruction for a unit Hilbert-Schmidt amplitude.
   All quantities are unscaled probabilities. The measured upper bound
   2*q ≤ 1 + d and d^2 + 4*(x-y)^2 = 1 come from the two singular values.
   Total variation at most 1/50 implies the two deficit hypotheses and
   the off-diagonal bound in the last theorem by hand. -/
namespace Veto
open Std Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

-- p,r are the diagonal probabilities.  Their deficits from 199/400
-- are bounded above by nonnegative a,b whose sum is at most 1/50.
theorem diagonal (p r a b x : R) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : 50*(a+b) ≤ 1) (hp : 199 ≤ 400*(p+a)) (hr : 199 ≤ 400*(r+b))
    (hx : 0 ≤ x) (hs : x^2 = p*r) : 194 < 400*x := by
  have h₀ : 0 ≤ 199 - 400*b := by grind
  have h₁ : 0 ≤ 400*p := by grind
  have h₂ := OrderedRing.mul_le_mul_of_nonneg_right
    (show 199 - 400*a ≤ 400*p by grind) h₀
  have h₃ := OrderedRing.mul_le_mul_of_nonneg_left
    (show 199 - 400*b ≤ 400*r by grind) h₁
  have h₄ := OrderedRing.mul_nonneg ha hb
  apply Classical.byContradiction
  intro hn
  have h₅ := OrderedRing.mul_nonneg
    (show 0 ≤ 194 - 400*x by grind) (show 0 ≤ 194 + 400*x by grind)
  grind

theorem offDiagonal (l t y : R) (ht : 40*(l+t) ≤ 1)
    (hl : 0 ≤ l) (hr : 0 ≤ t) (hs : y^2 = l*t) : 400*y ≤ 5 := by
  have h₀ := OrderedRing.sq_nonneg (a := l-t)
  have h₁ := OrderedRing.mul_nonneg
    (show 0 ≤ 1 - 40*(l+t) by grind) (show 0 ≤ 1 + 40*(l+t) by grind)
  apply Classical.byContradiction
  intro hn
  have h₂ := OrderedRing.mul_pos
    (show 0 < 400*y - 5 by grind) (show 0 < 400*y + 5 by grind)
  grind

theorem robust (p r l t a b x y d q : R)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ht : 50*(a+b) ≤ 1)
    (hp : 199 ≤ 400*(p+a)) (hr : 199 ≤ 400*(r+b))
    (hc : 40*(l+t) ≤ 1) (hl : 0 ≤ l) (ht' : 0 ≤ t)
    (hx : 0 ≤ x) (hs : x^2 = p*r) (hs' : y^2 = l*t)
    (hdisc : d^2 + 4*(x-y)^2 = 1) (hu : 2*q ≤ 1+d) : 3*q < 2 := by
  have h₀ := diagonal p r a b x ha hb ht hp hr hx hs
  have h₁ := offDiagonal l t y hc hl ht' hs'
  have h₂ := OrderedRing.mul_pos
    (show 0 < 400*(x-y) - 189 by grind) (show 0 < 400*(x-y) + 189 by grind)
  apply Classical.byContradiction
  intro hn
  have h₃ := OrderedRing.mul_nonneg
    (show 0 ≤ 3*d - 1 by grind) (show 0 ≤ 3*d + 1 by grind)
  grind

#print axioms diagonal
#print axioms offDiagonal
#print axioms robust
end Veto
